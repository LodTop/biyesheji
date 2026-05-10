from django.contrib import admin
from django.http import HttpResponse
from openpyxl import Workbook
from database import models


@admin.register(models.UserInfo)
class UserInfoAdmin(admin.ModelAdmin):

    list_display = ('username', 'create_time',)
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
