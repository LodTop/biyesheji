from pyspark.sql import SparkSession
import pandas as pd

# 创建SparkSession
spark = SparkSession.builder \
    .appName("Data Loading and Querying") \
    .config("spark.sql.warehouse.dir", "/user/hive/warehouse") \
    .enableHiveSupport() \
    .getOrCreate()

# 导入数据：使用 `spark.sql()` 运行 Hive 的 `LOAD DATA` 命令
load_data_query = '''
LOAD DATA LOCAL INPATH '/home/hadoop/data/data.csv' 
INTO TABLE data.products
'''
spark.sql(load_data_query)

# 查询前10条数据
query = 'SELECT * FROM data.products LIMIT 10'
df = spark.sql(query)

# 将结果转换为Pandas DataFrame
pandas_df = df.toPandas()

# 输出前10条数据
print(pandas_df)

# 关闭SparkSession
spark.stop()