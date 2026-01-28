from rest_framework.views import APIView
from django.shortcuts import render



class RegisterPage(APIView):

    def get(self,request):
        return render(request, "register.html")