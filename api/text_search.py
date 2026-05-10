from django.http import JsonResponse
from rest_framework.views import APIView
from database import models


class TextSearch(APIView):
    """弹幕搜索API - 支持按关键词搜索弹幕内容"""

    authentication_classes = []

    def get(self, request):
        data = {}

        try:
            keyword = request.GET.get('keyword', '').strip()
            cid = request.GET.get('cid', '')

            if not keyword:
                total_count = models.Text.objects.count()
                data["code"] = 200
                data["data"] = []
                data["total"] = total_count
                data["keyword"] = ""
                data["message"] = "获取成功"
                return JsonResponse(data)

            danmaku_query = models.Text.objects.all()

            if cid:
                danmaku_query = danmaku_query.filter(cid=cid)

            danmaku_query = danmaku_query.filter(text__icontains=keyword).order_by('time')

            danmu_data = []
            for danmu in danmaku_query:
                json_data = {
                    'id': danmu.id,
                    'text': danmu.text,
                    'time': danmu.time,
                    'name': danmu.name,
                    'cid': danmu.cid,
                }
                danmu_data.append(json_data)

            data["code"] = 200
            data["data"] = danmu_data
            data["total"] = len(danmu_data)
            data["keyword"] = keyword
            data["message"] = "搜索成功"
            return JsonResponse(data)
        except Exception as e:
            print(e)
            data["code"] = 444
            data["message"] = "请求异常"
            return JsonResponse(data)
