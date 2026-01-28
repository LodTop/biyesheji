from rest_framework.views import APIView
from django.shortcuts import render



class ResPage(APIView):

    def get(self,request):
        return render(request, "res.html")