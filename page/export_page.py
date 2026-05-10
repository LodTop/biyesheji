from rest_framework.views import APIView
from django.shortcuts import render


class ExportPage(APIView):

    def get(self, request):
        return render(request, "export.html")
