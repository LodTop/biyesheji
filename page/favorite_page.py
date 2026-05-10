from rest_framework.views import APIView
from django.shortcuts import render


class FavoritePage(APIView):

    def get(self, request):
        return render(request, "favorite.html")