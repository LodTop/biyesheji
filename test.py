import collections
import datetime
import random

from snownlp import SnowNLP

text = """垂柳斜向茉莉雨
向晚伴残笛
宣白落笔全是你
文细腻 字飘逸 人无语
梧桐秋风沙沙地
孤窗外疑是你
故事远去几华里
等结局 我犹豫 轻叹气
琴声里 愁几许 关于你
轻弹一首别离 还在爱你
缘分竟然默许 你离去
轻弹一首别离 名为茉莉雨
园中花瓣落地 了断了过去
而我酝酿情绪 举杯引醉意
梧桐秋风沙沙地
孤窗外疑是你
故事远去几华里
等结局 我犹豫 轻叹气
琴声里 愁几许 关于你
轻弹一首别离 还在爱你
缘分竟然默许 你离去
轻弹一首别离 名为茉莉雨
园中花瓣落地 了断了过去
而我酝酿情绪 举杯引醉意
烛火摇曳 皆因风起
泪晕墨迹 我在想你
枫红愁绪 秋冷了回忆
轻弹一首别离 放不下你
吟唱心事秘密伤继续
轻弹一首别离 名为茉莉雨
雨季后我溯溪 找你的消息
古镇老墙添绿 又一年过去
庭院开满茉莉 却等不到你"""







# 词性
def dict_speech(text):
    cixing_table = {
        "名词": [],
        "时间词": [],
        "处所词": [],
        "方位词": [],
        "动词": [],
        "形容词": [],
        "区别词": [],
        "状态词": [],
        "数词": [],
        "量词": [],
        "副词": [],
        "介词": [],
        "连词": [],
        "助词": [],
        "叹词": [],
        "语气词": [],
        "拟声词": [],
    }
    res_text = SnowNLP(text)
    for tuples in res_text.tags:
        if "n" in tuples[1]:
            cixing_table['名词'].append(tuples[0])
        if "t" in tuples[1]:
            cixing_table['时间词'].append(tuples[0])
        if "s" in tuples[1]:
            cixing_table['处所词'].append(tuples[0])
        if "f" in tuples[1]:
            cixing_table['方位词'].append(tuples[0])
        if "v" in tuples[1]:
            cixing_table['动词'].append(tuples[0])
        if "a" in tuples[1]:
            cixing_table['形容词'].append(tuples[0])
        if "b" in tuples[1]:
            cixing_table['区别词'].append(tuples[0])
        if "z" in tuples[1]:
            cixing_table['状态词'].append(tuples[0])
        if "m" in tuples[1]:
            cixing_table['数词'].append(tuples[0])
        if "q" in tuples[1]:
            cixing_table['量词'].append(tuples[0])
        if "d" in tuples[1]:
            cixing_table['副词'].append(tuples[0])
        if "p" in tuples[1]:
            cixing_table['介词'].append(tuples[0])
        if "c" in tuples[1]:
            cixing_table['连词'].append(tuples[0])
        if "u" in tuples[1]:
            cixing_table['助词'].append(tuples[0])
        if "e" in tuples[1]:
            cixing_table['叹词'].append(tuples[0])
        if "y" in tuples[1]:
            cixing_table['语气词'].append(tuples[0])
        if "o" in tuples[1]:
            cixing_table['拟声词'].append(tuples[0])
    return cixing_table



if __name__ == '__main__':
    keyword_list = []
    for keyword in SnowNLP(text).keywords(50):
        print(keyword)














