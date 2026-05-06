import random

from django.contrib import admin, messages
from django.contrib.admin.helpers import ACTION_CHECKBOX_NAME
from lxml import etree
from django.http import HttpResponse, JsonResponse
from django.utils.html import format_html
from database import models
from openpyxl import Workbook
from utils import requests_pro


@admin.register(models.UserInfo)
class UserInfo(admin.ModelAdmin):

    list_display = ('username','create_time',)
    list_filter = ['username',]

    list_per_page = 15

    actions = ["export_as_excel",]

    def export_as_excel(self, request, queryset):
        meta = self.model._meta
        field_names = [field.name for field in meta.fields]
        response = HttpResponse(content_type='application/msexcel')
        response['Content-Disposition'] = f'attachment; filename={meta}.xlsx'
        wb = Workbook()
        ws = wb.active
        ws.append(field_names)
        for obj in queryset:
            for field in field_names:
                data = [f'{getattr(obj, field)}' for field in field_names]
            ws.append(data)
        wb.save(response)
        return response
    export_as_excel.short_description = '导出表格'
    export_as_excel.type = 'warning'
    export_as_excel.icon = 'el-icon-download'


@admin.register(models.Text)
class Text(admin.ModelAdmin):

    list_display = ('name','cid','time')
    list_filter = ['cid','time']
    search_fields = ('name',)

    list_per_page = 15

    actions = ["export_as_excel",]

    def export_as_excel(self, request, queryset):
        meta = self.model._meta
        field_names = [field.name for field in meta.fields]
        response = HttpResponse(content_type='application/msexcel')
        response['Content-Disposition'] = f'attachment; filename={meta}.xlsx'
        wb = Workbook()
        ws = wb.active
        ws.append(field_names)
        for obj in queryset:
            for field in field_names:
                data = [f'{getattr(obj, field)}' for field in field_names]
            ws.append(data)
        wb.save(response)
        return response
    export_as_excel.short_description = '导出表格'
    export_as_excel.type = 'warning'
    export_as_excel.icon = 'el-icon-download'


@admin.register(models.PopularVideo)
class PopularVideoAdmin(admin.ModelAdmin):

    list_display = ('title', 'owner_name', 'view', 'danmaku', 'like', 'tname')
    list_filter = ['tname']
    search_fields = ('title', 'owner_name', 'bvid')

    list_per_page = 15



    actions = ["export_as_excel",]

    def export_as_excel(self, request, queryset):
        meta = self.model._meta
        field_names = [field.name for field in meta.fields]
        response = HttpResponse(content_type='application/msexcel')
        response['Content-Disposition'] = f'attachment; filename={meta}.xlsx'
        wb = Workbook()
        ws = wb.active
        ws.append(field_names)
        for obj in queryset:
            for field in field_names:
                data = [f'{getattr(obj, field)}' for field in field_names]
            ws.append(data)
        wb.save(response)
        return response
    export_as_excel.short_description = "导出表格"
    export_as_excel.type = 'warning'
    export_as_excel.icon = 'el-icon-download'


@admin.register(models.VideoFavorite)
class VideoFavoriteAdmin(admin.ModelAdmin):

    list_display = ('user', 'video', 'create_time')
    list_filter = ['user', 'create_time']
    search_fields = ('user__username', 'video__title', 'video__bvid')
    list_per_page = 15

    actions = ["export_as_excel",]

    def export_as_excel(self, request, queryset):
        meta = self.model._meta
        field_names = [field.name for field in meta.fields]
        response = HttpResponse(content_type='application/msexcel')
        response['Content-Disposition'] = f'attachment; filename={meta}.xlsx'
        wb = Workbook()
        ws = wb.active
        ws.append(field_names)
        for obj in queryset:
            for field in field_names:
                data = [f'{getattr(obj, field)}' for field in field_names]
            ws.append(data)
        wb.save(response)
        return response
    export_as_excel.short_description = "导出表格"
    export_as_excel.type = 'warning'
    export_as_excel.icon = 'el-icon-download'


admin.site.site_title = "B站数据分析后台"
admin.site.site_header = "B站数据分析后台"
admin.site.index_title = "后台管理"

admin.site.enable_nav_sidebar = True

admin.site.site_url = None