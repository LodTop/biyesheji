from rest_framework.views import APIView
from django.shortcuts import render



class LoginPage(APIView):

    def get(self,request):
        return render(request, "login.html")