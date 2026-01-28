from rest_framework.views import APIView
from django.shortcuts import render
from database import models
from django.http import JsonResponse


class Login(APIView):
    """
    登录接口 - 适配现有UserInfo模型
    """

    def post(self, request):
        username = request.data.get("username", "").strip()
        password = request.data.get("password", "")

        # 1. 基础验证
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

        # 3. 密码长度验证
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

        try:
            # 4. 查询用户
            user = models.UserInfo.objects.filter(
                username=username,
                password=password
            ).first()

            if user:
                # 5. 登录成功，设置session
                request.session['username'] = username
                request.session['user_id'] = user.id

                return JsonResponse({
                    'code': 200,
                    'message': '登录成功',
                    'data': {
                        'username': username
                    }
                })
            else:
                # 6. 用户名或密码错误
                return JsonResponse({
                    'code': 444,
                    'message': '账号或密码错误'
                })

        except Exception as e:
            # 7. 服务器错误
            print(f"登录错误: {e}")
            return JsonResponse({
                'code': 500,
                'message': '服务器错误，请稍后重试'
            })

    def get(self, request):
        """
        返回登录页面
        """
        return render(request, 'login.html')