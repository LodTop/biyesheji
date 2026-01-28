import random

from django.contrib import admin, messages
from django.contrib.admin.helpers import ACTION_CHECKBOX_NAME
from lxml import etree
from django.http import HttpResponse, JsonResponse
from django.utils.html import format_html
from database import models
from openpyxl import Workbook
from utils import requests_pro

"""
后台管理基于 Django admin 实现，用于数据管理与维护，
前台展示系统为自研页面
"""

@admin.register(models.UserInfo)
class UserInfo(admin.ModelAdmin):

    list_display = ('username','create_time',)
    list_filter = ['username',]

    list_per_page = 15

    actions = ["export_as_excel",]

    # 导出数据
    def export_as_excel(self, request, queryset):
        meta = self.model._meta  # 用于定义文件名, 格式为: app名.模型类名
        field_names = [field.name for field in meta.fields]  # 模型所有字段名
        response = HttpResponse(content_type='application/msexcel')            # 定义响应内容类型
        response['Content-Disposition'] = f'attachment; filename={meta}.xlsx'  # 定义响应数据格式
        wb = Workbook()  # 新建Workbook
        ws = wb.active  # 使用当前活动的Sheet表
        ws.append(field_names)  # 将模型字段名作为标题写入第一行
        for obj in queryset:  # 遍历选择的对象列表
            for field in field_names:
                data = [f'{getattr(obj, field)}' for field in field_names]  # 将模型属性值的文本格式组成列表
            ws.append(data)  # 写入模型属性值
        wb.save(response)  # 将数据存入响应内容
        return response
    export_as_excel.short_description = '导出表格'  # 该动作在admin中的显示文字
    export_as_excel.type = 'warning'
    export_as_excel.icon = 'el-icon-download'


@admin.register(models.Text)
class Text(admin.ModelAdmin):

    list_display = ('name','cid','time')
    list_filter = ['cid','time']
    search_fields = ('name',)

    list_per_page = 15

    actions = ["export_as_excel",]

    # 导出数据
    def export_as_excel(self, request, queryset):
        meta = self.model._meta  # 用于定义文件名, 格式为: app名.模型类名
        field_names = [field.name for field in meta.fields]  # 模型所有字段名
        response = HttpResponse(content_type='application/msexcel')            # 定义响应内容类型
        response['Content-Disposition'] = f'attachment; filename={meta}.xlsx'  # 定义响应数据格式
        wb = Workbook()  # 新建Workbook
        ws = wb.active  # 使用当前活动的Sheet表
        ws.append(field_names)  # 将模型字段名作为标题写入第一行
        for obj in queryset:  # 遍历选择的对象列表
            for field in field_names:
                data = [f'{getattr(obj, field)}' for field in field_names]  # 将模型属性值的文本格式组成列表
            ws.append(data)  # 写入模型属性值
        wb.save(response)  # 将数据存入响应内容
        return response
    export_as_excel.short_description = '导出表格'  # 该动作在admin中的显示文字
    export_as_excel.type = 'warning'
    export_as_excel.icon = 'el-icon-download'


@admin.register(models.PopularVideo)
class PopularVideoAdmin(admin.ModelAdmin):
    """热门视频管理"""
    
    list_display = ('title', 'owner_name', 'view', 'danmaku', 'like', 'tname')
    list_filter = ['tname']
    search_fields = ('title', 'owner_name', 'bvid')
    
    list_per_page = 15
    

    
    actions = ["export_as_excel",]

    # 导出数据
    def export_as_excel(self, request, queryset):
        meta = self.model._meta  # 用于定义文件名, 格式为: app名.模型类名
        field_names = [field.name for field in meta.fields]  # 模型所有字段名
        response = HttpResponse(content_type='application/msexcel')            # 定义响应内容类型
        response['Content-Disposition'] = f'attachment; filename={meta}.xlsx'  # 定义响应数据格式
        wb = Workbook()  # 新建Workbook
        ws = wb.active  # 使用当前活动的Sheet表
        ws.append(field_names)  # 将模型字段名作为标题写入第一行
        for obj in queryset:  # 遍历选择的对象列表
            for field in field_names:
                data = [f'{getattr(obj, field)}' for field in field_names]  # 将模型属性值的文本格式组成列表
            ws.append(data)  # 写入模型属性值
        wb.save(response)  # 将数据存入响应内容
        return response
    export_as_excel.short_description = '导出表格'  # 该动作在admin中的显示文字
    export_as_excel.type = 'warning'
    export_as_excel.icon = 'el-icon-download'















admin.site.site_title="后台管理"
admin.site.site_header="后台管理"
admin.site.index_title="后台管理"