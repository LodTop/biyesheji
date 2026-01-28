from django.http import JsonResponse
from rest_framework.views import APIView
from database import models


class PopularVideoList(APIView):
    """获取热门视频列表"""

    authentication_classes = []

    def get(self, request):
        data = {}
        
        try:
            # 获取查询参数
            page = int(request.GET.get('page', 1))
            page_size = int(request.GET.get('page_size', 0))  # 0表示获取所有数据
            
            # 如果page_size为0或很大，返回所有数据（用于前端分页）
            if page_size == 0 or page_size > 1000:
                videos = models.PopularVideo.objects.all().order_by('-id')
            else:
                # 计算分页
                start = (page - 1) * page_size
                end = start + page_size
                videos = models.PopularVideo.objects.all().order_by('-id')[start:end]
            
            video_list = []
            for video in videos:
                json_data = {
                    'id': video.id,
                    'aid': video.aid,
                    'title': video.title,
                    'pic': video.pic,
                    'cid': video.cid,
                    'short_link_v2': video.short_link_v2,
                    'view': video.view,
                    'danmaku': video.danmaku,
                    'reply': video.reply,
                    'favorite': video.favorite,
                    'coin': video.coin,
                    'share': video.share,
                    'like': video.like,
                    'bvid': video.bvid,
                    'tname': video.tname,
                    'owner_name': video.owner_name,
                }
                video_list.append(json_data)
            
            data["code"] = 200
            data["data"] = video_list
            data["total"] = models.PopularVideo.objects.count()
            return JsonResponse(data)
        except Exception as e:
            print(e)
            data["code"] = 444
            data["message"] = "请求异常"
            return JsonResponse(data)

