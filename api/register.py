from rest_framework.views import APIView
from django.shortcuts import render
from database import models
from django.http import JsonResponse
from django.db import IntegrityError
import re


class Register(APIView):
    """
    注册接口 - 适配现有UserInfo模型
    """

    def post(self, request):
        username = request.data.get("username", "").strip()
        password = request.data.get("password", "")

        # 1. 基础验证 - 用户名和密码必填
        if not username or not password:
            return JsonResponse({
                'code': 400,
                'message': '用户名和密码不能为空'
            })

        # 2. 用户名长度验证
        if len(username) < 3:
            return JsonResponse({
                'code': 400,
                'message': '用户名长度不能少于3个字符'
            })

        if len(username) > 32:
            return JsonResponse({
                'code': 400,
                'message': '用户名长度不能超过32个字符'
            })

        # 3. 用户名格式验证（字母、数字、下划线、中文）
        if not re.match(r'^[a-zA-Z0-9_\u4e00-\u9fa5]+$', username):
            return JsonResponse({
                'code': 400,
                'message': '用户名只能包含字母、数字、下划线和中文'
            })

        # 4. 密码长度验证
        if len(password) < 6:
            return JsonResponse({
                'code': 400,
                'message': '密码长度不能少于6个字符'
            })

        if len(password) > 64:
            return JsonResponse({
                'code': 400,
                'message': '密码长度不能超过64个字符'
            })

        # 5. 检查用户名是否已存在
        if models.UserInfo.objects.filter(username=username).exists():
            return JsonResponse({
                'code': 400,
                'message': '用户名已存在，请更换'
            })

        try:
            # 6. 创建新用户
            # 注意：这里使用明文密码存储，适配你现有的数据库结构
            # 生产环境强烈建议使用密码加密！
            models.UserInfo.objects.create(
                username=username,
                password=password
            )

            return JsonResponse({
                'code': 200,
                'message': '注册成功',
                'data': {
                    'username': username
                }
            })

        except IntegrityError as e:
            # 7. 数据库完整性错误（如唯一约束冲突）
            print(f"注册IntegrityError: {e}")
            return JsonResponse({
                'code': 400,
                'message': '用户名已存在'
            })

        except Exception as e:
            # 8. 其他服务器错误
            print(f"注册错误: {e}")
            return JsonResponse({
                'code': 500,
                'message': '服务器错误，请稍后重试'
            })

    def get(self, request):
        """
        返回注册页面
        """
        return render(request, 'register.html')