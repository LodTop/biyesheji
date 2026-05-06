from rest_framework.views import APIView
from django.shortcuts import render,redirect,HttpResponse
from database import models
from django.http import JsonResponse


class Register(APIView):

    def post(self,request):

        username = str(request.data.get("register_username"))
        password = str(request.data.get("register_password"))
        message = {}

        try:
            models.UserInfo.objects.create(username=username,password=password)
            message['code'] = 200
            message['message'] = "注册成功"
            return JsonResponse(message)
        except Exception as e:
            print(e)
            message['code'] = 444
            message['message'] = "注册失败"
            return JsonResponse(message)