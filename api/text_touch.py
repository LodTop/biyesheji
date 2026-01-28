from django.utils.timezone import make_aware
from rest_framework.views import APIView
from django.shortcuts import render, redirect, HttpResponse
from database import models
from django.http import JsonResponse
import requests
from fake_useragent import UserAgent
from lxml import etree
import re
from bs4 import BeautifulSoup as BS
import time




class ApiText(APIView):

    def post(self, request):

        name = str(request.data.get("name"))
        cid = str(request.data.get("cid"))
        message = {}
        try:
            # 爬取逻辑
            session = requests.Session()
            session.headers.update({'User-Agent': UserAgent().random})
            response = session.get(url=f'https://api.bilibili.com/x/v1/dm/list.so?oid={cid}')
            response.encoding = response.apparent_encoding
            soup = BS(response.text, 'xml')
            danmu_list = soup.find_all('d')
            for d in danmu_list:
                data_split = d['p'].split(",")
                temp_time = time.localtime(int(data_split[4]))
                danmu_time = time.strftime("%Y-%m-%d %H:%M:%S", temp_time)
                print("{}: {}".format(danmu_time, d.text))
                if models.Text.objects.filter(cid=cid,text=d.text).exists() == False:
                    models.Text.objects.create(name=name,text=d.text,cid=cid,time=danmu_time)
            message['code'] = 200
            message['message'] = "OK"
            return JsonResponse(message)
        except Exception as e:
            print(e)
            message['code'] = 444
            message['message'] = "注册失败"
            return JsonResponse(message)

