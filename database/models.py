from django.db import models
from django.utils.html import format_html




# Create your models here.
class UserInfo(models.Model):

    username = models.CharField(max_length=32,verbose_name="用户名")
    password = models.CharField(max_length=64,verbose_name="密码")
    create_time = models.DateTimeField(auto_now=True,verbose_name="注册时间")


    def __str__(self):
        return self.username

    class Meta:
        verbose_name = "用户信息"
        verbose_name_plural = verbose_name
        db_table = 'UserInfo'
        app_label = 'user_manage'




class Text(models.Model):

    name = models.CharField(max_length=32,verbose_name="标签")
    cid = models.CharField(max_length=32,verbose_name="CID")
    text = models.TextField(max_length=65500,verbose_name="弹幕")
    time = models.CharField(max_length=65,verbose_name="弹幕时间")

    def __str__(self):
        return self.name

    class Meta:
        verbose_name = "弹幕文本"
        verbose_name_plural = verbose_name
        db_table = 'Text'


class PopularVideo(models.Model):
    """B站热门视频数据模型"""
    aid = models.BigIntegerField(verbose_name="视频AID", unique=True)
    title = models.CharField(max_length=500, verbose_name="标题")
    pic = models.URLField(max_length=500, verbose_name="封面图")
    cid = models.BigIntegerField(verbose_name="CID")
    short_link_v2 = models.URLField(max_length=200, verbose_name="视频详情链接")
    
    # stat 统计信息
    view = models.BigIntegerField(default=0, verbose_name="播放数")
    danmaku = models.IntegerField(default=0, verbose_name="弹幕数")
    reply = models.IntegerField(default=0, verbose_name="评论数")
    favorite = models.IntegerField(default=0, verbose_name="收藏数")
    coin = models.IntegerField(default=0, verbose_name="投币数")
    share = models.IntegerField(default=0, verbose_name="分享数")
    now_rank = models.IntegerField(default=0, verbose_name="当前排名")
    his_rank = models.IntegerField(default=0, verbose_name="历史排名")
    like = models.IntegerField(default=0, verbose_name="点赞数")
    dislike = models.IntegerField(default=0, verbose_name="点踩数")
    vt = models.IntegerField(default=0, verbose_name="VT")
    vv = models.BigIntegerField(default=0, verbose_name="VV")
    fav_g = models.IntegerField(default=0, verbose_name="Fav_G")
    like_g = models.IntegerField(default=0, verbose_name="Like_G")
    
    # 其他信息
    bvid = models.CharField(max_length=50, verbose_name="BVID", blank=True)
    tname = models.CharField(max_length=100, verbose_name="分区名称", blank=True)
    owner_name = models.CharField(max_length=200, verbose_name="UP主名称", blank=True)

    def __str__(self):
        return self.title

    class Meta:
        verbose_name = "热门视频"
        verbose_name_plural = verbose_name
        db_table = 'PopularVideo'
        ordering = ['-id']


class VideoFavorite(models.Model):
    """用户收藏视频"""
    user = models.ForeignKey(UserInfo, on_delete=models.CASCADE, verbose_name="用户")
    video = models.ForeignKey(PopularVideo, on_delete=models.CASCADE, verbose_name="视频")
    create_time = models.DateTimeField(auto_now=True, verbose_name="收藏时间")

    def __str__(self):
        return f"{self.user.username} 收藏了 {self.video.title}"

    class Meta:
        verbose_name = "收藏视频"
        verbose_name_plural = verbose_name
        db_table = 'VideoFavorite'
        ordering = ['-create_time']
        unique_together = ('user', 'video')



