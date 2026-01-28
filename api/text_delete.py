from rest_framework.views import APIView

from database import models
from django.http import JsonResponse





class ApiDelete(APIView):

    def post(self, request):

        cid = str(request.data.get("text_id"))
        message = {}
        try:
            models.Text.objects.filter(cid=cid).all().delete()
            message['code'] = 200
            message['message'] = "OK"
            return JsonResponse(message)
        except Exception as e:
            print(e)
            message['code'] = 444
            message['message'] = "Eooer"
            return JsonResponse(message)

