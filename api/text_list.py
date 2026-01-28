from django.http import JsonResponse
from rest_framework.views import APIView
from rest_framework.pagination import PageNumberPagination  # rest_framework分页模块
from rest_framework import serializers   # rest_framework序列化模块
from rest_framework.response import Response
from database import models




class TextList(APIView):

    authentication_classes = []

    def get(self, request):

        data = {}

        try:
            res = models.Text.objects.values('name','cid').distinct()
            L = []
            for J in res:
                json_data = {}
                json_data['name'] = J.get('name')
                json_data['cid'] = J.get('cid')
                L.append(json_data)
            data["code"] = 200
            data["data"] = L
            return JsonResponse(data)
        except Exception as e:
            print(e)
            data["code"] = 444
            data["message"] = "请求异常"
            return JsonResponse(data)