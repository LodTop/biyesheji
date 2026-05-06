from rest_framework.views import APIView
from django.shortcuts import render, redirect, HttpResponse
from database import models
from django.http import JsonResponse
from django.contrib.auth import authenticate


class Login(APIView):

    def post(self, request):

        username = str(request.data.get("username"))
        password = str(request.data.get("password"))
        role = str(request.data.get("role", "user"))
        message = {}

        if role == "admin":
            from django.contrib.auth.models import User
            user = authenticate(username=username, password=password)
            if user and user.is_staff:
                from django.contrib.auth import login as auth_login
                auth_login(request, user)
                message['code'] = 200
                message['role'] = 'admin'
                message['message'] = "管理员登录成功"
                return JsonResponse(message)
            else:
                message['code'] = 444
                message['message'] = "管理员账号或密码错误"
                return JsonResponse(message)
        else:
            user = models.UserInfo.objects.filter(username=username, password=password).first()
            if user:
                request.session['username'] = username
                message['code'] = 200
                message['role'] = 'user'
                message['message'] = "登录成功"
                return JsonResponse(message)
            else:
                message['code'] = 444
                message['message'] = "账号或密码错误"
                return JsonResponse(message)
