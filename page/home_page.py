from rest_framework.views import APIView
from django.shortcuts import render



class HomePage(APIView):

    def get(self,request):
        return render(request, "home.html")