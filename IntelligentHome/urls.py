"""IntelligentHome URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/1.11/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  url(r'^$', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  url(r'^$', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.conf.urls import url, include
    2. Add a URL to urlpatterns:  url(r'^blog/', include('blog.urls'))

    选择DJ的项目进行启动程序

    前台：
        http://127.0.0.1:8000/login

    后台：
        http://127.0.0.1:8000/admin   超级管理员账号密码：admin   admin123



"""
from django.conf.urls import url
from django.contrib import admin

from api import register, login, text_touch, text_list, analysis, text_delete, popular_crawl, popular_video_list, text_detail, video_analysis, ai_analysis, video_favorite, video_compare, data_export, text_search
from page import login_page, register_page, home_page, res_page, data_page, favorite_page, export_page
from . import settings
from django.views.static import serve
from django.views.generic import RedirectView 


urlpatterns = [
    url(r'^$', RedirectView.as_view(url='/login', permanent=False)),
    url(r'admin/', admin.site.urls),

    # 注册接口
    url('api/register', register.Register.as_view()),
    # 登录接口
    url('api/login', login.Login.as_view()),

    url('api/touch', text_touch.ApiText.as_view()),

    url('api/delete', text_delete.ApiDelete.as_view()),

    url('api/list', text_list.TextList.as_view()),

    url('api/analysis', analysis.Analysis.as_view()),

    url('api/popular_crawl', popular_crawl.PopularCrawl.as_view()),

    url('api/popular_video_list', popular_video_list.PopularVideoList.as_view()),

    url('api/text_detail', text_detail.TextDetail.as_view()),

    url('api/video_analysis', video_analysis.VideoAnalysis.as_view()),

    url('api/ai_analysis', ai_analysis.AiAnalysis.as_view()),

    url('api/video_favorite', video_favorite.VideoFavorite.as_view()),

    url('api/video_compare', video_compare.VideoCompare.as_view()),

    url(r'^api/data_export', data_export.DataExport.as_view()),

    url(r'^api/text_search', text_search.TextSearch.as_view()),

    # 登录
    url(r'^login', login_page.LoginPage.as_view()),
    # 注册
    url(r'^register', register_page.RegisterPage.as_view()),
    # 首页
    url(r'^home', home_page.HomePage.as_view()),

    url(r'^res', res_page.ResPage.as_view()),

    url(r'^data', data_page.DataPage.as_view()),

    url(r'^favorite', favorite_page.FavoritePage.as_view()),

    url(r'^export', export_page.ExportPage.as_view()),

    url(r'^media/(?P<path>.*)', serve, {"document_root": settings.MEDIA_ROOT}),

]
