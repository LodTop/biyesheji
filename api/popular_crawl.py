from rest_framework.views import APIView
from django.http import JsonResponse
from database import models
import requests
from fake_useragent import UserAgent
import json
import time


class PopularCrawl(APIView):
    """爬取B站综合热门视频"""

    def post(self, request):
        pages = int(request.data.get("pages", 5))  # 默认5页
        
        message = {}
        try:
            session = requests.Session()
            ua = UserAgent()
            headers = {
                'User-Agent': ua.random,
                'Referer': 'https://www.bilibili.com/v/popular/all',
                'Accept': 'application/json, text/plain, */*',
                'Accept-Language': 'zh-CN,zh;q=0.9,en;q=0.8',
            }
            session.headers.update(headers)
            
            total_count = 0
            error_count = 0
            
            # 遍历每一页
            for page in range(1, pages + 1):
                try:
                    url = f'https://api.bilibili.com/x/web-interface/popular?ps=20&pn={page}'
                    print("url",url)
                    response = session.get(url, timeout=10)
                    
                    if response.status_code != 200:
                        print(f"第{page}页请求失败，状态码: {response.status_code}")
                        error_count += 1
                        continue
                    
                    data = response.json()
                    
                    if data.get('code') != 0:
                        print(f"第{page}页返回错误: {data.get('message')}")
                        error_count += 1
                        continue
                    
                    video_list = data.get('data', {}).get('list', [])
                    
                    if not video_list:
                        print(f"第{page}页没有数据")
                        break
                    
                    # 处理每个视频
                    for video in video_list:
                        try:
                            aid = video.get('aid')
                            if not aid:
                                continue
                            
                            # 检查是否已存在
                            if models.PopularVideo.objects.filter(aid=aid).exists():
                                continue
                            
                            # 获取统计信息
                            stat = video.get('stat', {})
                            owner = video.get('owner', {})
                            
                            # 创建记录
                            if models.PopularVideo.objects.filter(aid=aid).exists() == False:
                                models.PopularVideo.objects.create(
                                    aid=aid,
                                    title=video.get('title', ''),
                                    pic=video.get('pic', ''),
                                    cid=video.get('cid', 0),
                                    short_link_v2=video.get('short_link_v2', ''),
                                    
                                    # stat 统计信息
                                    view=stat.get('view', 0),
                                    danmaku=stat.get('danmaku', 0),
                                    reply=stat.get('reply', 0),
                                    favorite=stat.get('favorite', 0),
                                    coin=stat.get('coin', 0),
                                    share=stat.get('share', 0),
                                    now_rank=stat.get('now_rank', 0),
                                    his_rank=stat.get('his_rank', 0),
                                    like=stat.get('like', 0),
                                    dislike=stat.get('dislike', 0),
                                    vt=stat.get('vt', 0),
                                    vv=stat.get('vv', 0),
                                    fav_g=stat.get('fav_g', 0),
                                    like_g=stat.get('like_g', 0),
                                    
                                    # 其他信息
                                    bvid=video.get('bvid', ''),
                                    tname=video.get('tname', ''),
                                    owner_name=owner.get('name', ''),
                                )
                            
                            total_count += 1
                            
                        except Exception as e:
                            print(f"处理视频数据时出错: {e}")
                            error_count += 1
                            continue
                    
                    # 每页之间稍作延迟，避免请求过快
                    time.sleep(0.5)
                    
                except Exception as e:
                    print(f"第{page}页爬取失败: {e}")
                    error_count += 1
                    continue
            
            message['code'] = 200
            message['message'] = f"爬取完成！成功: {total_count} 条，失败: {error_count} 次"
            message['data'] = {
                'total': total_count,
                'errors': error_count
            }
            return JsonResponse(message)
            
        except Exception as e:
            print(f"爬取过程出错: {e}")
            message['code'] = 444
            message['message'] = f"爬取失败: {str(e)}"
            return JsonResponse(message)

