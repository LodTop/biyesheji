from pyspark.sql import SparkSession


# 创建SparkSession
spark = SparkSession.builder \
    .appName("Create Database and Tables") \
    .config("spark.sql.warehouse.dir", "/user/hive/warehouse") \
    .enableHiveSupport() \
    .getOrCreate()

# 删除所有数据库（保留默认数据库）
databases = spark.sql('SHOW DATABASES')
for db in databases.collect():
    db_name = db['namespace']
    if db_name not in ['default']:  # 保留默认数据库
        drop_database_query = f'DROP DATABASE IF EXISTS {db_name} CASCADE'
        spark.sql(drop_database_query)
        print(f'Dropped database: {db_name}')

# 创建数据库
spark.sql('CREATE DATABASE IF NOT EXISTS data')

# 使用数据库
spark.sql('USE data')

# 创建 Text 表（弹幕文本表）
create_text_table = '''
CREATE TABLE IF NOT EXISTS text (
    name                       STRING COMMENT '标签',
    cid                        STRING COMMENT 'CID',
    text                       STRING COMMENT '弹幕',
    time                       STRING COMMENT '弹幕时间'
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY '\t'
STORED AS TEXTFILE
'''
spark.sql(create_text_table)
print('Created table: text')

# 创建 PopularVideo 表（热门视频表）
create_video_table = '''
CREATE TABLE IF NOT EXISTS popular_video (
    aid                        BIGINT COMMENT '视频AID',
    title                      STRING COMMENT '标题',
    pic                        STRING COMMENT '封面图',
    cid                        BIGINT COMMENT 'CID',
    short_link_v2              STRING COMMENT '视频详情链接',
    view                       BIGINT COMMENT '播放数',
    danmaku                    INT COMMENT '弹幕数',
    reply                      INT COMMENT '评论数',
    favorite                   INT COMMENT '收藏数',
    coin                       INT COMMENT '投币数',
    share                      INT COMMENT '分享数',
    now_rank                   INT COMMENT '当前排名',
    his_rank                   INT COMMENT '历史排名',
    like                       INT COMMENT '点赞数',
    dislike                    INT COMMENT '点踩数',
    vt                         INT COMMENT 'VT',
    vv                         BIGINT COMMENT 'VV',
    fav_g                      INT COMMENT 'Fav_G',
    like_g                     INT COMMENT 'Like_G',
    bvid                       STRING COMMENT 'BVID',
    tname                      STRING COMMENT '分区名称',
    owner_name                 STRING COMMENT 'UP主名称'
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY '\t'
STORED AS TEXTFILE
'''
spark.sql(create_video_table)
print('Created table: popular_video')

# 查询所有数据库
databases = spark.sql('SHOW DATABASES')
for db in databases.collect():
    print(f"==> 数据库: {db['namespace']}")

# 关闭SparkSession
spark.stop()