from rest_framework.views import APIView
from django.http import JsonResponse
from database import models
import requests
from fake_useragent import UserAgent
import traceback


class VideoFavorite(APIView):

    def post(self, request):
        data = {}
        try:
            action = request.data.get('action', '')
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

            if action == 'add':
                video_aid = request.data.get('aid')
                if not video_aid:
                    data['code'] = 400
                    data['message'] = "缺少视频aid参数"
                    return JsonResponse(data)

                video = models.PopularVideo.objects.filter(aid=video_aid).first()
                if not video:
                    data['code'] = 404
                    data['message'] = "视频不存在"
                    return JsonResponse(data)

                favorite, created = models.VideoFavorite.objects.get_or_create(
                    user=user,
                    video=video
                )

                if created:
                    data['code'] = 200
                    data['message'] = "收藏成功"
                else:
                    data['code'] = 200
                    data['message'] = "已收藏"

                return JsonResponse(data)

            elif action == 'remove':
                video_aid = request.data.get('aid')
                if not video_aid:
                    data['code'] = 400
                    data['message'] = "缺少视频aid参数"
                    return JsonResponse(data)

                deleted_count, _ = models.VideoFavorite.objects.filter(
                    user=user,
                    video__aid=video_aid
                ).delete()

                if deleted_count > 0:
                    data['code'] = 200
                    data['message'] = "已取消收藏"
                else:
                    data['code'] = 200
                    data['message'] = "未收藏"

                return JsonResponse(data)

            elif action == 'list':
                page = int(request.data.get('page', 1))
                page_size = int(request.data.get('page_size', 20))

                favorites = models.VideoFavorite.objects.filter(user=user).order_by('-create_time')
                total = favorites.count()

                start = (page - 1) * page_size
                end = start + page_size
                favorites = favorites[start:end]

                favorite_list = []
                for fav in favorites:
                    video = fav.video
                    favorite_list.append({
                        'id': fav.id,
                        'aid': video.aid,
                        'bvid': video.bvid,
                        'title': video.title,
                        'pic': video.pic,
                        'tname': video.tname,
                        'owner_name': video.owner_name,
                        'view': video.view,
                        'like': video.like,
                        'danmaku': video.danmaku,
                        'short_link_v2': video.short_link_v2,
                        'favorite_time': fav.create_time.strftime('%Y-%m-%d %H:%M:%S') if fav.create_time else ''
                    })

                data['code'] = 200
                data['data'] = {
                    'total': total,
                    'page': page,
                    'page_size': page_size,
                    'total_pages': (total + page_size - 1) // page_size if total > 0 else 0,
                    'list': favorite_list
                }
                return JsonResponse(data)

            elif action == 'check':
                video_aid = request.data.get('aid')
                if not video_aid:
                    data['code'] = 400
                    data['message'] = "缺少视频aid参数"
                    return JsonResponse(data)

                is_favorited = models.VideoFavorite.objects.filter(
                    user=user,
                    video__aid=video_aid
                ).exists()

                data['code'] = 200
                data['data'] = {
                    'is_favorited': is_favorited
                }
                return JsonResponse(data)

            elif action == 'add_custom':
                bvid = request.data.get('bvid')
                custom_name = request.data.get('name', '').strip()

                if not bvid:
                    data['code'] = 400
                    data['message'] = "请输入视频BV号"
                    return JsonResponse(data)

                try:
                    session = requests.Session()
                    session.headers.update({'User-Agent': UserAgent().random})

                    api_url = f'https://api.bilibili.com/x/web-interface/view?bvid={bvid}'
                    resp = session.get(api_url, timeout=10)
                    resp.raise_for_status()
                    result = resp.json()

                    if result.get('code') != 0:
                        data['code'] = 404
                        data['message'] = f"获取视频信息失败: {result.get('message', '视频不存在')}"
                        return JsonResponse(data)

                    video_data = result.get('data', {})
                    aid = video_data.get('aid')
                    title = custom_name if custom_name else video_data.get('title', '未命名视频')
                    pic = video_data.get('pic', '')
                    cid = video_data.get('cid', '')
                    bvid = video_data.get('bvid', '')
                    tname = video_data.get('tname', '')
                    owner = video_data.get('owner', {})
                    owner_name = owner.get('name', '') if owner else ''
                    short_link_v2 = video_data.get('short_link_v2', '')

                    stat_data = video_data.get('stat', {})
                    view = stat_data.get('view', 0)
                    like = stat_data.get('like', 0)
                    danmaku = stat_data.get('danmaku', 0)
                    reply = stat_data.get('reply', 0)
                    favorite = stat_data.get('favorite', 0)
                    coin = stat_data.get('coin', 0)
                    share = stat_data.get('share', 0)
                    now_rank = stat_data.get('now_rank', 0)
                    his_rank = stat_data.get('his_rank', 0)

                    video, created = models.PopularVideo.objects.get_or_create(
                        aid=aid,
                        defaults={
                            'title': title,
                            'pic': pic,
                            'cid': cid,
                            'short_link_v2': short_link_v2,
                            'bvid': bvid,
                            'tname': tname,
                            'owner_name': owner_name,
                            'view': view,
                            'like': like,
                            'danmaku': danmaku,
                            'reply': reply,
                            'favorite': favorite,
                            'coin': coin,
                            'share': share,
                            'now_rank': now_rank,
                            'his_rank': his_rank,
                        }
                    )

                    if not created and custom_name:
                        video.title = custom_name
                        video.save()

                    favorite, fav_created = models.VideoFavorite.objects.get_or_create(
                        user=user,
                        video=video
                    )

                    if fav_created:
                        data['code'] = 200
                        data['message'] = "添加成功"
                    else:
                        data['code'] = 200
                        data['message'] = "已在收藏列表中"

                except requests.exceptions.Timeout:
                    data['code'] = 408
                    data['message'] = "请求超时，请重试"
                except Exception as e:
                    print(traceback.print_exc())
                    data['code'] = 500
                    data['message'] = f"添加失败: {str(e)}"

                return JsonResponse(data)

            else:
                data['code'] = 400
                data['message'] = "未知操作"
                return JsonResponse(data)

        except Exception as e:
            print(traceback.print_exc())
            data['code'] = 500
            data['message'] = str(e)
            return JsonResponse(data)