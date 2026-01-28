from pyspark.sql import SparkSession
from pyspark.sql.functions import col, count, sum as spark_sum, avg, max as spark_max, min as spark_min
from pyspark.sql.types import StructType, StructField, StringType, IntegerType, LongType

# 创建SparkSession，启用Hive支持
spark = SparkSession.builder \
    .appName('DanmakuVideoAnalysis') \
    .config("spark.sql.warehouse.dir", "/user/hive/warehouse") \
    .enableHiveSupport() \
    .getOrCreate()

# 使用数据库
spark.sql('USE data')

# ========== 1. 创建分析结果表 ==========

# 创建高频词汇分析表
spark.sql('''
    CREATE TABLE IF NOT EXISTS top_words_analysis (
        word STRING COMMENT '词汇',
        count_value INT COMMENT '出现次数'
    )
''')
print('Created table: top_words_analysis')

# 创建情感分布分析表
spark.sql('''
    CREATE TABLE IF NOT EXISTS sentiment_distribution (
        sentiment_type STRING COMMENT '情感类型',
        count_value INT COMMENT '数量',
        rate DOUBLE COMMENT '占比'
    )
''')
print('Created table: sentiment_distribution')

# 创建词性分布分析表
spark.sql('''
    CREATE TABLE IF NOT EXISTS pos_distribution (
        pos_name STRING COMMENT '词性名称',
        count_value INT COMMENT '数量'
    )
''')
print('Created table: pos_distribution')

# 创建分区视频分布分析表
spark.sql('''
    CREATE TABLE IF NOT EXISTS partition_distribution (
        partition_name STRING COMMENT '分区名称',
        video_count INT COMMENT '视频数量',
        total_view BIGINT COMMENT '总播放量',
        avg_view DOUBLE COMMENT '平均播放量'
    )
''')
print('Created table: partition_distribution')

# 创建UP主分析表
spark.sql('''
    CREATE TABLE IF NOT EXISTS owner_analysis (
        owner_name STRING COMMENT 'UP主名称',
        video_count INT COMMENT '视频数量',
        total_view BIGINT COMMENT '总播放量',
        total_like INT COMMENT '总点赞数',
        avg_view DOUBLE COMMENT '平均播放量'
    )
''')
print('Created table: owner_analysis')

# 创建视频数据关联分析表
spark.sql('''
    CREATE TABLE IF NOT EXISTS video_correlation (
        view BIGINT COMMENT '播放量',
        like INT COMMENT '点赞数',
        favorite INT COMMENT '收藏数',
        coin INT COMMENT '投币数',
        share INT COMMENT '分享数',
        danmaku INT COMMENT '弹幕数'
    )
''')
print('Created table: video_correlation')

# 创建互动率分析表
spark.sql('''
    CREATE TABLE IF NOT EXISTS interaction_stats (
        avg_danmaku_rate DOUBLE COMMENT '平均弹幕率',
        avg_reply_rate DOUBLE COMMENT '平均评论率',
        avg_like_rate DOUBLE COMMENT '平均点赞率',
        avg_favorite_rate DOUBLE COMMENT '平均收藏率'
    )
''')
print('Created table: interaction_stats')

# 创建基础统计表
spark.sql('''
    CREATE TABLE IF NOT EXISTS basic_stats (
        total_count INT COMMENT '总数量',
        total_view BIGINT COMMENT '总播放量',
        total_danmaku INT COMMENT '总弹幕数',
        total_like INT COMMENT '总点赞数',
        total_favorite INT COMMENT '总收藏数',
        avg_view DOUBLE COMMENT '平均播放量',
        avg_danmaku DOUBLE COMMENT '平均弹幕数',
        avg_like DOUBLE COMMENT '平均点赞数'
    )
''')
print('Created table: basic_stats')

# ========== 2. 执行分析并插入数据 ==========

# 2.1 基础统计（PopularVideo）
print('\n=== 执行基础统计分析 ===')
basic_stats_df = spark.sql('''
    SELECT 
        COUNT(*) as total_count,
        SUM(view) as total_view,
        SUM(danmaku) as total_danmaku,
        SUM(like) as total_like,
        SUM(favorite) as total_favorite,
        AVG(view) as avg_view,
        AVG(danmaku) as avg_danmaku,
        AVG(like) as avg_like
    FROM popular_video
''')
basic_stats_df.write.mode("overwrite").insertInto("basic_stats")
print('✓ 基础统计分析完成')

# 2.2 分区分布分析
print('\n=== 执行分区分布分析 ===')
partition_df = spark.sql('''
    SELECT 
        COALESCE(tname, '未分类') as partition_name,
        COUNT(*) as video_count,
        SUM(view) as total_view,
        AVG(view) as avg_view
    FROM popular_video
    GROUP BY tname
    ORDER BY video_count DESC
    LIMIT 10
''')
partition_df.write.mode("overwrite").insertInto("partition_distribution")
print('✓ 分区分布分析完成')

# 2.3 UP主分析
print('\n=== 执行UP主分析 ===')
owner_df = spark.sql('''
    SELECT 
        owner_name,
        COUNT(*) as video_count,
        SUM(view) as total_view,
        SUM(like) as total_like,
        AVG(view) as avg_view
    FROM popular_video
    WHERE owner_name IS NOT NULL AND owner_name != ''
    GROUP BY owner_name
    ORDER BY total_view DESC
    LIMIT 10
''')
owner_df.write.mode("overwrite").insertInto("owner_analysis")
print('✓ UP主分析完成')

# 2.4 视频数据关联分析
print('\n=== 执行视频数据关联分析 ===')
correlation_df = spark.sql('''
    SELECT 
        view,
        like,
        favorite,
        coin,
        share,
        danmaku
    FROM popular_video
    WHERE view > 0
    LIMIT 50
''')
correlation_df.write.mode("overwrite").insertInto("video_correlation")
print('✓ 视频数据关联分析完成')

# 2.5 互动率分析
print('\n=== 执行互动率分析 ===')
interaction_df = spark.sql('''
    SELECT 
        AVG(CASE WHEN view > 0 THEN (danmaku * 100.0 / view) ELSE 0 END) as avg_danmaku_rate,
        AVG(CASE WHEN view > 0 THEN (reply * 100.0 / view) ELSE 0 END) as avg_reply_rate,
        AVG(CASE WHEN view > 0 THEN (like * 100.0 / view) ELSE 0 END) as avg_like_rate,
        AVG(CASE WHEN view > 0 THEN (favorite * 100.0 / view) ELSE 0 END) as avg_favorite_rate
    FROM popular_video
    WHERE view > 0
    LIMIT 100
''')
interaction_df.write.mode("overwrite").insertInto("interaction_stats")
print('✓ 互动率分析完成')

# 2.6 弹幕文本分析（高频词汇）- 需要从Text表分析
print('\n=== 执行高频词汇分析 ===')
# 注意：这里假设Text表中有text字段，实际分析需要分词处理
# 由于Spark SQL不直接支持中文分词，这里先创建表结构，实际分词需要在应用层处理
top_words_df = spark.sql('''
    SELECT 
        '示例词汇' as word,
        0 as count_value
    FROM text
    LIMIT 1
''')
top_words_df.write.mode("overwrite").insertInto("top_words_analysis")
print('✓ 高频词汇分析表已创建（实际分词需要在应用层处理）')

# 2.7 情感分布分析 - 需要从Text表分析，但Text表中没有情感字段
# 实际情感分析需要在应用层使用NLP工具处理
print('\n=== 执行情感分布分析 ===')
sentiment_df = spark.createDataFrame([
    ('正面情绪', 0, 0.0),
    ('负面情绪', 0, 0.0),
    ('中性情绪', 0, 0.0)
], ['sentiment_type', 'count_value', 'rate'])
sentiment_df.write.mode("overwrite").insertInto("sentiment_distribution")
print('✓ 情感分布分析表已创建（实际情感分析需要在应用层处理）')

# 2.8 词性分布分析 - 需要从Text表分析，但需要分词和词性标注
print('\n=== 执行词性分布分析 ===')
pos_df = spark.createDataFrame([
    ('名词', 0),
    ('动词', 0),
    ('形容词', 0)
], ['pos_name', 'count_value'])
pos_df.write.mode("overwrite").insertInto("pos_distribution")
print('✓ 词性分布分析表已创建（实际词性分析需要在应用层处理）')

# 停止SparkSession
spark.stop()