from django.http import JsonResponse
from rest_framework.views import APIView
from database import models
from django.db.models import Sum, Avg, Max, Min, Count, Q
import traceback


class VideoAnalysis(APIView):
    """PopularVideo 数据联合分析"""

    authentication_classes = []

    def get(self, request):
        data = {}
        
        try:
            videos = models.PopularVideo.objects.all()
            total_count = videos.count()
            
            if total_count == 0:
                data['code'] = 404
                data['message'] = "暂无视频数据"
                return JsonResponse(data)

            # ========== 1. 基础统计 ==========
            total_view = videos.aggregate(Sum('view'))['view__sum'] or 0
            total_danmaku = videos.aggregate(Sum('danmaku'))['danmaku__sum'] or 0
            total_reply = videos.aggregate(Sum('reply'))['reply__sum'] or 0
            total_like = videos.aggregate(Sum('like'))['like__sum'] or 0
            total_favorite = videos.aggregate(Sum('favorite'))['favorite__sum'] or 0
            total_coin = videos.aggregate(Sum('coin'))['coin__sum'] or 0
            total_share = videos.aggregate(Sum('share'))['share__sum'] or 0
            
            avg_view = videos.aggregate(Avg('view'))['view__avg'] or 0
            avg_danmaku = videos.aggregate(Avg('danmaku'))['danmaku__avg'] or 0
            avg_like = videos.aggregate(Avg('like'))['like__avg'] or 0
            
            max_view = videos.aggregate(Max('view'))['view__max'] or 0
            max_like = videos.aggregate(Max('like'))['like__max'] or 0
            
            data['basic_stats'] = {
                'total_count': total_count,
                'total_view': total_view,
                'total_danmaku': total_danmaku,
                'total_reply': total_reply,
                'total_like': total_like,
                'total_favorite': total_favorite,
                'total_coin': total_coin,
                'total_share': total_share,
                'avg_view': round(avg_view, 2),
                'avg_danmaku': round(avg_danmaku, 2),
                'avg_like': round(avg_like, 2),
                'max_view': max_view,
                'max_like': max_like
            }

            # ========== 2. 分区分布分析 ==========
            partition_stats = videos.values('tname').annotate(
                count=Count('id'),
                total_view=Sum('view'),
                total_like=Sum('like'),
                avg_view=Avg('view')
            ).order_by('-count')[:10]
            
            partition_list = []
            for item in partition_stats:
                partition_list.append({
                    'name': item['tname'] or '未分类',
                    'count': item['count'],
                    'total_view': item['total_view'] or 0,
                    'total_like': item['total_like'] or 0,
                    'avg_view': round(item['avg_view'] or 0, 2)
                })
            data['partition_distribution'] = partition_list

            # ========== 3. UP主分析（TOP10） ==========
            owner_stats = videos.values('owner_name').annotate(
                count=Count('id'),
                total_view=Sum('view'),
                total_like=Sum('like'),
                avg_view=Avg('view')
            ).filter(owner_name__isnull=False).exclude(owner_name='').order_by('-total_view')[:10]
            
            owner_list = []
            for item in owner_stats:
                owner_list.append({
                    'name': item['owner_name'],
                    'count': item['count'],
                    'total_view': item['total_view'] or 0,
                    'total_like': item['total_like'] or 0,
                    'avg_view': round(item['avg_view'] or 0, 2)
                })
            data['owner_analysis'] = owner_list

            # ========== 4. 互动率分析 ==========
            # 计算弹幕率、评论率、点赞率等
            interaction_data = []
            for video in videos[:100]:  # 分析前100个视频
                if video.view > 0:
                    danmaku_rate = round((video.danmaku / video.view) * 100, 4)
                    reply_rate = round((video.reply / video.view) * 100, 4)
                    like_rate = round((video.like / video.view) * 100, 4)
                    favorite_rate = round((video.favorite / video.view) * 100, 4)
                    
                    interaction_data.append({
                        'view': video.view,
                        'danmaku_rate': danmaku_rate,
                        'reply_rate': reply_rate,
                        'like_rate': like_rate,
                        'favorite_rate': favorite_rate
                    })
            
            # 计算平均互动率
            if interaction_data:
                avg_danmaku_rate = sum([x['danmaku_rate'] for x in interaction_data]) / len(interaction_data)
                avg_reply_rate = sum([x['reply_rate'] for x in interaction_data]) / len(interaction_data)
                avg_like_rate = sum([x['like_rate'] for x in interaction_data]) / len(interaction_data)
                avg_favorite_rate = sum([x['favorite_rate'] for x in interaction_data]) / len(interaction_data)
            else:
                avg_danmaku_rate = avg_reply_rate = avg_like_rate = avg_favorite_rate = 0
            
            data['interaction_stats'] = {
                'avg_danmaku_rate': round(avg_danmaku_rate, 4),
                'avg_reply_rate': round(avg_reply_rate, 4),
                'avg_like_rate': round(avg_like_rate, 4),
                'avg_favorite_rate': round(avg_favorite_rate, 4),
                'interaction_data': interaction_data[:20]  # 返回前20条用于图表
            }

            # ========== 5. 排名变化分析 ==========
            rank_change_data = []
            for video in videos.filter(Q(now_rank__gt=0) | Q(his_rank__gt=0))[:50]:
                rank_change = 0
                if video.now_rank > 0 and video.his_rank > 0:
                    rank_change = video.his_rank - video.now_rank  # 正数表示上升，负数表示下降
                elif video.now_rank > 0:
                    rank_change = -video.now_rank  # 新上榜
                
                rank_change_data.append({
                    'now_rank': video.now_rank,
                    'his_rank': video.his_rank,
                    'rank_change': rank_change,
                    'view': video.view
                })
            
            # 统计排名变化分布
            rank_up = len([x for x in rank_change_data if x['rank_change'] > 0])
            rank_down = len([x for x in rank_change_data if x['rank_change'] < 0])
            rank_stable = len([x for x in rank_change_data if x['rank_change'] == 0])
            
            data['rank_analysis'] = {
                'rank_up': rank_up,
                'rank_down': rank_down,
                'rank_stable': rank_stable,
                'rank_change_data': rank_change_data[:20]
            }

            # ========== 6. 热门指标TOP排行 ==========
            # TOP播放量
            top_view = videos.order_by('-view')[:10].values('title', 'view', 'like', 'danmaku', 'tname')
            # TOP点赞数
            top_like = videos.order_by('-like')[:10].values('title', 'view', 'like', 'danmaku', 'tname')
            # TOP弹幕数
            top_danmaku = videos.order_by('-danmaku')[:10].values('title', 'view', 'like', 'danmaku', 'tname')
            
            data['top_rankings'] = {
                'top_view': list(top_view),
                'top_like': list(top_like),
                'top_danmaku': list(top_danmaku)
            }

            # ========== 7. 数据关联分析 ==========
            # 播放量与点赞、收藏的关系分析
            correlation_data = []
            for video in videos[:50]:
                if video.view > 0:
                    correlation_data.append({
                        'view': video.view,
                        'like': video.like,
                        'favorite': video.favorite,
                        'coin': video.coin,
                        'share': video.share,
                        'danmaku': video.danmaku
                    })
            
            data['correlation_data'] = correlation_data

            # ========== 8. 综合评分分析 ==========
            # 基于多个指标计算综合评分
            score_data = []
            for video in videos[:30]:
                if video.view > 0:
                    # 综合评分 = (点赞率*0.3 + 收藏率*0.2 + 弹幕率*0.2 + 评论率*0.15 + 投币率*0.15) * 100
                    like_score = (video.like / video.view) * 0.3
                    favorite_score = (video.favorite / video.view) * 0.2
                    danmaku_score = (video.danmaku / video.view) * 0.2
                    reply_score = (video.reply / video.view) * 0.15
                    coin_score = (video.coin / video.view) * 0.15
                    
                    total_score = (like_score + favorite_score + danmaku_score + reply_score + coin_score) * 100
                    
                    score_data.append({
                        'title': video.title[:30] + '...' if len(video.title) > 30 else video.title,
                        'score': round(total_score, 2),
                        'view': video.view,
                        'like': video.like
                    })
            
            score_data.sort(key=lambda x: x['score'], reverse=True)
            data['score_analysis'] = score_data[:15]

            data['code'] = 200
            return JsonResponse(data)

        except Exception as e:
            print(traceback.print_exc())
            data['code'] = 444
            data['message'] = str(e)
            return JsonResponse(data)

