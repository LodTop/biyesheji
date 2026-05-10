from rest_framework.views import APIView
from django.http import JsonResponse
from database import models
import traceback


class VideoCompare(APIView):

    def post(self, request):
        data = {}
        try:
            username = request.session.get('username')
            if not username:
                data['code'] = 401
                data['message'] = "请先登录"
                return JsonResponse(data)

            user = models.UserInfo.objects.filter(username=username).first()
            if not user:
                data['code'] = 401
                data['message'] = "用户不存在"
                return JsonResponse(data)

            aids = request.data.get('aids', [])
            if not aids:
                data['code'] = 400
                data['message'] = "缺少视频aid列表"
                return JsonResponse(data)

            if not isinstance(aids, list):
                data['code'] = 400
                data['message'] = "aids必须是列表"
                return JsonResponse(data)

            if len(aids) < 2:
                data['code'] = 400
                data['message'] = "至少选择2个视频进行对比"
                return JsonResponse(data)

            if len(aids) > 5:
                data['code'] = 400
                data['message'] = "最多选择5个视频进行对比"
                return JsonResponse(data)

            videos = models.PopularVideo.objects.filter(aid__in=aids)
            if videos.count() < 2:
                data['code'] = 404
                data['message'] = "视频不存在"
                return JsonResponse(data)

            video_list = []
            for v in videos:
                view = v.view if v.view else 0
                like = v.like if v.like else 0
                danmaku = v.danmaku if v.danmaku else 0
                reply = v.reply if v.reply else 0
                favorite = v.favorite if v.favorite else 0
                coin = v.coin if v.coin else 0
                share = v.share if v.share else 0

                like_rate = (like / view * 100) if view > 0 else 0
                danmaku_rate = (danmaku / view * 100) if view > 0 else 0
                reply_rate = (reply / view * 100) if view > 0 else 0
                favorite_rate = (favorite / view * 100) if view > 0 else 0
                coin_rate = (coin / view * 100) if view > 0 else 0
                share_rate = (share / view * 100) if view > 0 else 0

                video_list.append({
                    'aid': v.aid,
                    'bvid': v.bvid,
                    'title': v.title,
                    'pic': v.pic,
                    'tname': v.tname,
                    'owner_name': v.owner_name,
                    'short_link_v2': v.short_link_v2,
                    'view': view,
                    'like': like,
                    'danmaku': danmaku,
                    'reply': reply,
                    'favorite': favorite,
                    'coin': coin,
                    'share': share,
                    'like_rate': round(like_rate, 2),
                    'danmaku_rate': round(danmaku_rate, 2),
                    'reply_rate': round(reply_rate, 2),
                    'favorite_rate': round(favorite_rate, 2),
                    'coin_rate': round(coin_rate, 2),
                    'share_rate': round(share_rate, 2)
                })

            total_view = sum(v['view'] for v in video_list)
            total_like = sum(v['like'] for v in video_list)
            total_danmaku = sum(v['danmaku'] for v in video_list)
            total_reply = sum(v['reply'] for v in video_list)
            total_favorite = sum(v['favorite'] for v in video_list)
            total_coin = sum(v['coin'] for v in video_list)
            total_share = sum(v['share'] for v in video_list)

            for v in video_list:
                v['view_percent'] = round((v['view'] / total_view * 100), 2) if total_view > 0 else 0
                v['like_percent'] = round((v['like'] / total_like * 100), 2) if total_like > 0 else 0
                v['danmaku_percent'] = round((v['danmaku'] / total_danmaku * 100), 2) if total_danmaku > 0 else 0
                v['reply_percent'] = round((v['reply'] / total_reply * 100), 2) if total_reply > 0 else 0

            best_view = max(video_list, key=lambda x: x['view']) if video_list else None
            best_like = max(video_list, key=lambda x: x['like']) if video_list else None
            best_danmaku = max(video_list, key=lambda x: x['danmaku']) if video_list else None
            best_reply = max(video_list, key=lambda x: x['reply']) if video_list else None
            best_favorite = max(video_list, key=lambda x: x['favorite']) if video_list else None
            best_coin = max(video_list, key=lambda x: x['coin']) if video_list else None
            best_share = max(video_list, key=lambda x: x['share']) if video_list else None
            best_like_rate = max(video_list, key=lambda x: x['like_rate']) if video_list else None
            best_danmaku_rate = max(video_list, key=lambda x: x['danmaku_rate']) if video_list else None
            best_reply_rate = max(video_list, key=lambda x: x['reply_rate']) if video_list else None
            best_favorite_rate = max(video_list, key=lambda x: x['favorite_rate']) if video_list else None
            best_coin_rate = max(video_list, key=lambda x: x['coin_rate']) if video_list else None
            best_share_rate = max(video_list, key=lambda x: x['share_rate']) if video_list else None

            comparison_result = []
            for i, v1 in enumerate(video_list):
                for v2 in video_list[i+1:]:
                    comparison_result.append({
                        'video1': {'aid': v1['aid'], 'title': v1['title'][:20] + '...' if len(v1['title']) > 20 else v1['title']},
                        'video2': {'aid': v2['aid'], 'title': v2['title'][:20] + '...' if len(v2['title']) > 20 else v2['title']},
                        'view_diff': v1['view'] - v2['view'],
                        'like_diff': v1['like'] - v2['like'],
                        'danmaku_diff': v1['danmaku'] - v2['danmaku'],
                        'view_winner': v1['aid'] if v1['view'] > v2['view'] else v2['aid'],
                        'like_winner': v1['aid'] if v1['like'] > v2['like'] else v2['aid'],
                        'danmaku_winner': v1['aid'] if v1['danmaku'] > v2['danmaku'] else v2['aid']
                    })

            data['code'] = 200
            data['data'] = {
                'videos': video_list,
                'summary': {
                    'total_view': total_view,
                    'total_like': total_like,
                    'total_danmaku': total_danmaku,
                    'total_reply': total_reply,
                    'total_favorite': total_favorite,
                    'total_coin': total_coin,
                    'total_share': total_share,
                    'video_count': len(video_list)
                },
                'rankings': {
                    'best_view': {'aid': best_view['aid'], 'title': best_view['title'], 'value': best_view['view']} if best_view else None,
                    'best_like': {'aid': best_like['aid'], 'title': best_like['title'], 'value': best_like['like']} if best_like else None,
                    'best_danmaku': {'aid': best_danmaku['aid'], 'title': best_danmaku['title'], 'value': best_danmaku['danmaku']} if best_danmaku else None,
                    'best_reply': {'aid': best_reply['aid'], 'title': best_reply['title'], 'value': best_reply['reply']} if best_reply else None,
                    'best_favorite': {'aid': best_favorite['aid'], 'title': best_favorite['title'], 'value': best_favorite['favorite']} if best_favorite else None,
                    'best_coin': {'aid': best_coin['aid'], 'title': best_coin['title'], 'value': best_coin['coin']} if best_coin else None,
                    'best_share': {'aid': best_share['aid'], 'title': best_share['title'], 'value': best_share['share']} if best_share else None,
                    'best_like_rate': {'aid': best_like_rate['aid'], 'title': best_like_rate['title'], 'value': best_like_rate['like_rate']} if best_like_rate else None,
                    'best_danmaku_rate': {'aid': best_danmaku_rate['aid'], 'title': best_danmaku_rate['title'], 'value': best_danmaku_rate['danmaku_rate']} if best_danmaku_rate else None,
                    'best_reply_rate': {'aid': best_reply_rate['aid'], 'title': best_reply_rate['title'], 'value': best_reply_rate['reply_rate']} if best_reply_rate else None,
                    'best_favorite_rate': {'aid': best_favorite_rate['aid'], 'title': best_favorite_rate['title'], 'value': best_favorite_rate['favorite_rate']} if best_favorite_rate else None,
                    'best_coin_rate': {'aid': best_coin_rate['aid'], 'title': best_coin_rate['title'], 'value': best_coin_rate['coin_rate']} if best_coin_rate else None,
                    'best_share_rate': {'aid': best_share_rate['aid'], 'title': best_share_rate['title'], 'value': best_share_rate['share_rate']} if best_share_rate else None
                },
                'comparison': comparison_result
            }
            return JsonResponse(data)

        except Exception as e:
            print(traceback.print_exc())
            data['code'] = 500
            data['message'] = str(e)
            return JsonResponse(data)