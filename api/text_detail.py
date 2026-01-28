from django.http import JsonResponse
from rest_framework.views import APIView
from database import models


class TextDetail(APIView):
    """获取指定CID的弹幕列表"""

    authentication_classes = []

    def get(self, request):
        data = {}
        
        try:
            # 获取CID参数
            cid = request.GET.get('cid')
            
            if not cid:
                data["code"] = 400
                data["message"] = "缺少CID参数"
                return JsonResponse(data)
            
            # 获取该CID的所有弹幕
            danmu_list = models.Text.objects.filter(cid=cid).order_by('time')
            
            # 构建返回数据
            danmu_data = []
            for danmu in danmu_list:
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
            data["message"] = "获取成功"
            return JsonResponse(data)
        except Exception as e:
            print(e)
            data["code"] = 444
            data["message"] = "请求异常"
            return JsonResponse(data)

