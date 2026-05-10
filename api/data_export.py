import csv
import io
from django.http import JsonResponse, HttpResponse
from rest_framework.views import APIView
from database import models


class DataExport(APIView):
    """数据导出API - 支持导出弹幕数据和热门视频数据"""

    authentication_classes = []

    def get(self, request):
        export_type = request.GET.get('type', '')
        file_format = request.GET.get('file_format', 'csv')

        if export_type == 'danmaku':
            return self.export_danmaku(file_format)
        elif export_type == 'video':
            return self.export_video(file_format)
        elif export_type == 'danmaku_by_cid':
            cid = request.GET.get('cid', '')
            return self.export_danmaku_by_cid(cid, file_format)
        else:
            return JsonResponse({"code": 400, "message": "不支持的导出类型"})

    def export_danmaku(self, format_type):
        """导出所有弹幕数据"""
        danmaku_list = models.Text.objects.all().order_by('-id')

        if format_type == 'csv':
            return self._danmaku_to_csv(danmaku_list)
        else:
            return self._danmaku_to_excel(danmaku_list)

    def export_danmaku_by_cid(self, cid, format_type):
        """导出指定CID的弹幕数据"""
        if not cid:
            return JsonResponse({"code": 400, "message": "缺少CID参数"})

        danmaku_list = models.Text.objects.filter(cid=cid).order_by('time')

        if format_type == 'csv':
            return self._danmaku_to_csv(danmaku_list, filename_prefix=f"danmaku_{cid}")
        else:
            return self._danmaku_to_excel(danmaku_list, filename_prefix=f"danmaku_{cid}")

    def export_video(self, format_type):
        """导出热门视频数据"""
        video_list = models.PopularVideo.objects.all().order_by('-id')

        if format_type == 'csv':
            return self._video_to_csv(video_list)
        else:
            return self._video_to_excel(video_list)

    def _danmaku_to_csv(self, danmaku_list, filename_prefix="danmaku_all"):
        """弹幕数据导出为CSV"""
        output = io.StringIO()
        writer = csv.writer(output)
        writer.writerow(['ID', '标签', 'CID', '弹幕内容', '弹幕时间'])

        for danmaku in danmaku_list:
            writer.writerow([
                danmaku.id,
                danmaku.name,
                danmaku.cid,
                danmaku.text,
                danmaku.time,
            ])

        response = HttpResponse(output.getvalue(), content_type='text/csv; charset=utf-8-sig')
        response['Content-Disposition'] = f'attachment; filename="{filename_prefix}.csv"'
        return response

    def _danmaku_to_excel(self, danmaku_list, filename_prefix="danmaku_all"):
        """弹幕数据导出为Excel (使用CSV格式，Excel可打开)"""
        output = io.StringIO()
        writer = csv.writer(output)
        writer.writerow(['ID', '标签', 'CID', '弹幕内容', '弹幕时间'])

        for danmaku in danmaku_list:
            writer.writerow([
                danmaku.id,
                danmaku.name,
                danmaku.cid,
                danmaku.text,
                danmaku.time,
            ])

        response = HttpResponse(output.getvalue(), content_type='text/csv; charset=utf-8-sig')
        response['Content-Disposition'] = f'attachment; filename="{filename_prefix}.csv"'
        return response

    def _video_to_csv(self, video_list):
        """视频数据导出为CSV"""
        output = io.StringIO()
        writer = csv.writer(output)
        writer.writerow([
            'ID', '标题', 'BVID', 'CID', 'UP主', '分区',
            '播放数', '弹幕数', '评论数', '点赞数', '收藏数',
            '投币数', '分享数', '当前排名', '历史排名'
        ])

        for video in video_list:
            writer.writerow([
                video.aid,
                video.title,
                video.bvid,
                video.cid,
                video.owner_name,
                video.tname,
                video.view,
                video.danmaku,
                video.reply,
                video.like,
                video.favorite,
                video.coin,
                video.share,
                video.now_rank,
                video.his_rank,
            ])

        response = HttpResponse(output.getvalue(), content_type='text/csv; charset=utf-8-sig')
        response['Content-Disposition'] = 'attachment; filename="video_data.csv"'
        return response

    def _video_to_excel(self, video_list):
        """视频数据导出为Excel (使用CSV格式，Excel可打开)"""
        output = io.StringIO()
        writer = csv.writer(output)
        writer.writerow([
            'ID', '标题', 'BVID', 'CID', 'UP主', '分区',
            '播放数', '弹幕数', '评论数', '点赞数', '收藏数',
            '投币数', '分享数', '当前排名', '历史排名'
        ])

        for video in video_list:
            writer.writerow([
                video.aid,
                video.title,
                video.bvid,
                video.cid,
                video.owner_name,
                video.tname,
                video.view,
                video.danmaku,
                video.reply,
                video.like,
                video.favorite,
                video.coin,
                video.share,
                video.now_rank,
                video.his_rank,
            ])

        response = HttpResponse(output.getvalue(), content_type='text/csv; charset=utf-8-sig')
        response['Content-Disposition'] = 'attachment; filename="video_data.csv"'
        return response
