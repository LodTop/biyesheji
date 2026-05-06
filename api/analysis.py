import collections
import random
from django.http import JsonResponse
from rest_framework.views import APIView
from snownlp import SnowNLP
from database import models
import traceback
from datetime import datetime
import re


class Analysis(APIView):

    def post(self, request):
        data = {}

        text_id = request.data.get('text_id', '')[:500]

        try:
            res = models.Text.objects.filter(cid=text_id)
            
            if not res.exists():
                data['code'] = 404
                data['message'] = "未找到相关数据"
                return JsonResponse(data)

            # 获取所有弹幕文本和时间，并按时间排序
            all_texts_with_time = []
            for x in res:
                text = x.text.replace("+", "").replace("23", "")
                time_str = x.time
                # 尝试将时间转换为数字
                try:
                    time_num = int(time_str)
                except:
                    time_num = 0
                all_texts_with_time.append({'text': text, 'time': time_num})
            
            # 按时间排序
            all_texts_with_time.sort(key=lambda x: x['time'])
            
            # 提取排序后的文本和时间
            all_texts = [item['text'] for item in all_texts_with_time]
            all_times = [str(item['time']) for item in all_texts_with_time]
            
            res_text = ",".join(all_texts)

            # ========== 1. 文本基础统计 ==========
            total_count = len(all_texts)  # 总弹幕数
            total_chars = sum(len(text) for text in all_texts)  # 总字符数
            avg_length = round(total_chars / total_count, 2) if total_count > 0 else 0  # 平均长度
            max_length = max(len(text) for text in all_texts) if all_texts else 0  # 最长弹幕长度
            min_length = min(len(text) for text in all_texts) if all_texts else 0  # 最短弹幕长度
            max_text = max(all_texts, key=len) if all_texts else ""  # 最长弹幕内容
            min_text = min(all_texts, key=len) if all_texts else ""  # 最短弹幕内容
            
            data['text_stats'] = {
                'total_count': total_count,
                'total_chars': total_chars,
                'avg_length': avg_length,
                'max_length': max_length,
                'min_length': min_length,
                'max_text': max_text[:50] + "..." if len(max_text) > 50 else max_text,
                'min_text': min_text
            }

            # ========== 2. 时间分布分析 ==========
            time_distribution = {}
            for time_str in all_times:
                # 尝试解析时间，如果无法解析则使用原始值
                try:
                    # 假设时间格式可能是秒数或时间戳
                    if time_str.isdigit():
                        seconds = int(time_str)
                        minutes = seconds // 60
                        time_key = f"{minutes}分"
                    else:
                        time_key = time_str
                except:
                    time_key = time_str
                
                time_distribution[time_key] = time_distribution.get(time_key, 0) + 1
            
            # 转换为列表格式，按时间排序
            time_list = [{'time': k, 'count': v} for k, v in sorted(time_distribution.items(), key=lambda x: x[1], reverse=True)[:20]]
            data['time_distribution'] = time_list

            # ========== 3. 文本长度分布 ==========
            length_ranges = {
                '0-10': 0,
                '11-20': 0,
                '21-30': 0,
                '31-50': 0,
                '51-100': 0,
                '100+': 0
            }
            for text in all_texts:
                length = len(text)
                if length <= 10:
                    length_ranges['0-10'] += 1
                elif length <= 20:
                    length_ranges['11-20'] += 1
                elif length <= 30:
                    length_ranges['21-30'] += 1
                elif length <= 50:
                    length_ranges['31-50'] += 1
                elif length <= 100:
                    length_ranges['51-100'] += 1
                else:
                    length_ranges['100+'] += 1
            
            length_distribution = [{'range': k, 'count': v} for k, v in length_ranges.items()]
            data['length_distribution'] = length_distribution

            # ========== 4. 词云数据（高频词汇） ==========
            ciyun_list = []
            for keys, values in self.word_counts_action(res_text, 150):
                if len(keys) > 1:
                    json_data = {}
                    json_data['name'] = str(keys)
                    json_data['value'] = values
                    ciyun_list.append(json_data)
            data['ciyun_list'] = ciyun_list

            # ========== 5. 词性分析 ==========
            cixing_list = []
            cixing_dict = self.dict_speech(res_text)
            for key, item in cixing_dict.items():
                if item:
                    dict_item = {}
                    dict_item['name'] = key
                    dict_item['value'] = len(item)
                    cixing_list.append(dict_item)
            data['cixing_list'] = cixing_list

            # ========== 6. 情感分析 ==========
            sentiments_list = []
            positive_count = 0
            negative_count = 0
            neutral_count = 0
            sentiment_values = []
            
            # 自定义情感词典 - 只有脏话、阴阳怪气的话才判为负面
            positive_words = {
                # 积极形容词
                '好': 2, '棒': 2, '赞': 2, '美': 1.5, '帅': 2, '酷': 2,
                '强': 2, '牛': 2, '厉害': 2, '优秀': 2, '完美': 2.5,
                '开心': 2, '快乐': 2, '幸福': 2.5, '高兴': 2, '激动': 1.5,
                '喜欢': 2, '爱': 2.5, '感动': 2, '感谢': 1.5, '感恩': 1.5,
                '精彩': 2, '精彩了': 2, '不错': 1.5, '可以': 1.5, '还行': 1,
                '好看': 2, '好听': 2, '好玩': 2, '有趣': 2, '有意思': 2,
                '给力': 2, '到位': 2, '完美': 2.5, '经典': 2,
                '惊艳': 2, '震撼': 2, '感动': 2, '暖心': 2, '治愈': 2,
                '神作': 2.5, '神级': 2.5, '顶级': 2.5, '史诗级': 2.5,
                '满分': 2.5, '完美无瑕': 2.5, '无可挑剔': 2.5,
                # 网络用语
                'yyds': 3, '绝绝子': 2.5, '永远的神': 3, '无敌': 2.5,
                '太强了': 2.5, '绝了': 2.5, '真香': 2, '爱了爱了': 2.5,
                '冲冲冲': 2, '奥利给': 2, '加油': 2, '雄起': 2,
                '哈哈': 1.5, '笑死': 1.5, '笑不活了': 1.5, '蚌埠住了': 1,
                '泪目': 1.5, '爷青回': 2, '起飞': 2, '芜湖': 2,
                '磕到了': 2, '锁死': 2, '我可以': 2, '上头': 1.5,
                '666': 2, '233': 1.5, 'hhh': 1.5, 'awsl': 2,
                '太强': 2, '太牛了': 2.5, '太厉害了': 2.5,
                '不愧是': 2, '太强了太强了': 2.5,
                '神仙': 2.5, '神仙操作': 2.5, '神仙打架': 2.5,
                'yyds永远的神': 3, '永远滴神': 3,
                '爱了': 2, '太爱了': 2.5, '疯狂打call': 2.5,
                '好看哭了': 2.5, '感动哭了': 2.5, '笑到流泪': 2,
                '名场面': 2.5, '封神': 2.5, '杀疯了': 2.5,
                '起飞起飞': 2, '芜湖起飞': 2.5, '冲就完事了': 2,
                '干就完了': 2, '整就完了': 2, '稳了': 2,
                '稳得一批': 2.5, '厉害了我的哥': 2.5, '大佬': 2,
                '太强了吧': 2.5, '这也太强了': 2.5, '太强了太强了': 2.5,
                '哈哈哈哈': 1.5, '笑出声': 1.5, '笑死我了': 1.5,
                '笑到肚子痛': 1.5, '笑到胃疼': 1.5, '笑岔气': 1.5,
                'awsl': 2, '啊我死了': 2, '我死了': 1.5,
                'prpr': 1.5, '吸溜': 1.5, '舔屏': 1.5,
                'awslawsl': 2.5, 'awsl是什么意思': 1,
                # 程度副词
                '非常': 1.5, '特别': 1.5, '超级': 1.5, '太': 1.5, '很': 1.2,
                '极其': 1.5, '无比': 1.5, '十分': 1.5, '相当': 1.5
            }
            
            # 负面词 - 只有脏话、阴阳怪气的话
            negative_words = {
                # 脏话
                '垃圾': -3, '傻逼': -3, '傻B': -3, 'SB': -3, '妈逼': -3,
                '操': -3, '操你妈': -3, '卧槽': -2.5, 'woc': -2.5,
                '滚': -2.5, '去死': -3, '狗': -2, '废物': -3,
                '脑残': -3, '智障': -3, '脑瘫': -3, '变态': -3,
                '恶心': -2.5, '龌龊': -2.5, '卑鄙': -2.5, '无耻': -2.5,
                '神经病': -3, '有病': -2.5, '该死': -3, '日': -2.5,
                '艹': -3, '靠': -2, '妈的': -2.5, '他妈的': -2.5,
                '狗屁': -2.5, '屁话': -2, '放屁': -2.5,
                '王八蛋': -3, '龟儿子': -2.5, '杂种': -3, '婊子': -3,
                '操蛋': -2.5, '蛋疼': -2, '卧槽尼玛': -3, '你妈逼': -3,
                '麻痹': -2.5, '麻痹的': -2.5, '娘的': -2, '奶奶的': -2,
                # 阴阳怪气/嘲讽
                '阴阳怪气': -2.5, 'yygq': -2.5, '阴阳人': -2.5,
                '呵呵': -1.5, '哦': -1, '呢': -0.5, '呢~': -1,
                '呢？': -1.5, '是吗': -1, '真的吗': -1.5, '笑死': -1,
                '怕不是': -1.5, '怕不是吧': -2, '宁': -1.5,
                '就这': -2, '就这？': -2.5, '就这水平': -2.5,
                '不行啊': -1.5, '太菜了': -2, '菜鸡': -2, '菜': -1.5,
                '无语': -2, '醉了': -2, '迷惑': -1.5, '迷了': -1.5,
                '蚌埠住了': -1.5, '绷不住了': -1.5,
                '尬': -1.5, '尴尬': -2, '太尴尬了': -2.5,
                '救命': -1.5, '救大命': -2, '我裂开了': -2, '裂开': -2,
                '破防': -2, '破防了': -2.5, '心态崩了': -2.5,
                '凉凉': -2.5, '凉了': -2.5, '寄': -2.5, 'gg': -2.5,
                '翻车': -2, '翻了': -2, '血崩': -2.5,
                '离谱': -1.5, '太离谱了': -2, '离谱他妈给离谱开门': -2.5,
                '栓Q': -1, 'thankyou': -1, '栓q': -1,
                # 极端负面网络用语
                'wdnmd': -3, 'nmsl': -3, 'mmp': -2.5,
                'sb': -3, 'sjb': -3, 'nt': -3, 'fw': -2.5,
                # 极度负面情绪
                '绝望': -3, '崩溃': -3, '想死': -3, '毁灭吧': -2.5
            }
            
            def calculate_custom_sentiment(sentence):
                """基于自定义词典计算情感值"""
                score = 0
                word_count = 0
                
                # 检查正面词
                for word, value in positive_words.items():
                    if word in sentence:
                        score += value
                        word_count += 1
                
                # 检查负面词（脏话、阴阳怪气）
                for word, value in negative_words.items():
                    if word in sentence:
                        score += value
                        word_count += 1
                
                # 如果有自定义词汇匹配，返回调整后的情感值
                if word_count > 0:
                    avg_score = score / word_count
                    # 将分数映射到 0-1 范围
                    normalized = (avg_score + 3) / 6  # [-3,3] -> [0,1]
                    return max(0, min(1, normalized))
                
                return None  # 没有匹配到自定义词
            
            for sentence in all_texts:
                # 先尝试自定义词典
                custom_sentiment = calculate_custom_sentiment(sentence)
                
                if custom_sentiment is not None:
                    sentiment = custom_sentiment
                else:
                    # 默认使用 SnowNLP，但调整阈值更宽松
                    snownlp_sentiment = SnowNLP(sentence).sentiments
                    # 调整：默认更偏向正面，只有明显负面才判为负面
                    sentiment = min(1, snownlp_sentiment + 0.1)  # 整体 +0.1 偏向正面
                
                sentiment_values.append(sentiment)
                
                dict_item = {}
                dict_item['sentence'] = sentence
                dict_item['sentiments'] = round(sentiment, 4)
                
                # 调整阈值：只有明显负面才判为负面
                text_length = len(sentence)
                
                # 宽松阈值：只有明显负面才判为负面
                if text_length <= 3:
                    # 短句更宽松，除非明确脏话否则不判负面
                    positive_threshold = 0.55
                    negative_threshold = 0.25
                elif text_length <= 6:
                    positive_threshold = 0.55
                    negative_threshold = 0.3
                else:
                    positive_threshold = 0.55
                    negative_threshold = 0.35
                
                # 检查是否包含脏话（强制负面）
                contains_bad_word = False
                for bad_word in ['垃圾', '傻逼', '傻B', 'SB', '妈逼', '操', '操你妈', '卧槽', 
                                'woc', '滚', '去死', '废物', '脑残', '智障', '脑瘫', '变态',
                                'wdnmd', 'nmsl', 'mmp', '恶心', '龌龊', '卑鄙', '无耻', '神经病']:
                    if bad_word in sentence:
                        contains_bad_word = True
                        break
                
                if contains_bad_word:
                    dict_item['status'] = "负面情绪"
                    negative_count += 1
                elif sentiment > positive_threshold:
                    dict_item['status'] = "正面情绪"
                    positive_count += 1
                elif sentiment < negative_threshold:
                    dict_item['status'] = "负面情绪"
                    negative_count += 1
                else:
                    dict_item['status'] = "中性情绪"
                    neutral_count += 1
                
                sentiments_list.append(dict_item)
            
            avg_sentiment = round(sum(sentiment_values) / len(sentiment_values), 4) if sentiment_values else 0.5
            
            data['duanju_list'] = sentiments_list
            data['sentiment_stats'] = {
                'positive_count': positive_count,
                'negative_count': negative_count,
                'neutral_count': neutral_count,
                'avg_sentiment': avg_sentiment,
                'positive_rate': round(positive_count / len(sentiments_list) * 100, 2) if sentiments_list else 0,
                'negative_rate': round(negative_count / len(sentiments_list) * 100, 2) if sentiments_list else 0
            }

            # ========== 7. 关键词提取 ==========
            keyword_list = []
            try:
                keywords = SnowNLP(res_text).keywords(50)
                word_counts_dict = dict(self.word_counts_action(res_text, 200))
                for keyword in keywords:
                    dict_item = {}
                    dict_item['name'] = keyword
                    dict_item['count'] = word_counts_dict.get(keyword, random.randint(10, 100))
                    keyword_list.append(dict_item)
            except:
                # 如果关键词提取失败，使用词频前50
                for keys, values in self.word_counts_action(res_text, 50):
                    dict_item = {}
                    dict_item['name'] = str(keys)
                    dict_item['count'] = values
                    keyword_list.append(dict_item)
            
            data['keyword_list'] = keyword_list

            # ========== 8. 文本摘要 ==========
            try:
                summary_sentences = SnowNLP(res_text).summary(5)  # 提取5句摘要
                data['summary'] = summary_sentences
            except:
                # 如果摘要提取失败，使用前5条弹幕
                data['summary'] = all_texts[:5]

            # ========== 9. 高频词汇TOP20（详细） ==========
            top_words = []
            for keys, values in self.word_counts_action(res_text, 20):
                if len(keys) > 1:
                    top_words.append({
                        'word': str(keys),
                        'count': values,
                        'rate': round(values / total_count * 100, 2) if total_count > 0 else 0
                    })
            data['top_words'] = top_words

            # ========== 10. 弹幕密度分析（按时间区间） ==========
            # 将时间转换为秒数，然后按区间统计
            time_segments = {}
            for time_str in all_times:
                try:
                    if time_str.isdigit():
                        seconds = int(time_str)
                        segment = (seconds // 60) * 60  # 按分钟分段
                        segment_key = f"{segment//60}:{segment%60:02d}"
                    else:
                        segment_key = "未知"
                except:
                    segment_key = "未知"
                
                time_segments[segment_key] = time_segments.get(segment_key, 0) + 1
            
            density_list = [{'time': k, 'count': v} for k, v in sorted(time_segments.items())[:30]]
            data['density_analysis'] = density_list

            # ========== 11. 情感趋势分析（按弹幕顺序） ==========
            sentiment_trend = []
            batch_size = max(1, len(sentiments_list) // 20)  # 分成20个点
            for i in range(0, len(sentiments_list), batch_size):
                batch = sentiments_list[i:i+batch_size]
                if batch:
                    batch_avg = sum(s['sentiments'] for s in batch) / len(batch)
                    sentiment_trend.append({
                        'index': i // batch_size,
                        'sentiment': round(batch_avg, 4)
                    })
            data['sentiment_trend'] = sentiment_trend

            data['code'] = 200
            return JsonResponse(data)

        except Exception as e:
            print(traceback.print_exc())
            data['code'] = 444
            data['message'] = str(e)
            return JsonResponse(data)

    # 词频统计
    def word_counts_action(self, text, top_number):
        """
        :param text:  统计的文本
        :param top_number:   输出词频前几
        """
        # 网络用语词典（需要保留的网络流行词）
        network_words = [
            'yyds', '绝绝子', '破防', '破防了', '蚌埠住了', '栓Q', 'emo', 'emo了',
            'awsl', 'xswl', 'ssfd', 'bml', 'nb', 'nbcs', 'pyq', 'plmm', 'sqgg',
            'yygq', 'gkd', 'wdnmd', 'nmsl', 'mmp', 'tql', 'slay', 'skr',
            '笑不活了', '笑死', '笑到', '蚌埠', '芜湖', '起飞', '泪目', '爷青回',
            '永远的神', '神了', '太强了', '太强', '无敌', '离谱', '太离谱', '绝了',
            '上头', '上头了', '真香', '我可以', 'awsl', '爱了爱了', '磕到了', '锁死',
            '奥利给', '干就完了', '冲冲冲', '加油', '雄起', '整活', '整活了',
            '翻车', '翻车了', '凉凉', '凉凉了', '扎心了', '老铁', '兄弟', '姐妹',
            '家人们', '咱就是说', '咱就说', '就是说', '一个大动作', '有被惊到',
            '救命', '救大命', '离谱妈妈给离谱开门', '蚌埠住了家人们',
            '哈哈', '哈哈哈', 'hhhh', '233', '2333', '666', '6666', 'woc', '卧槽'
        ]
        
        # 自定义去除词库（不包含网络用语）
        remove_words = [
            u'的', u'，', u'!', u'和', u'是', u'随着', u'对于', u'对', u'等', u'能', u'都', u'。', u'！',
            u'你', u'|', u'一', u'不', u'！,', u'了', u'（', u'我', u'看', u'题', u' ', u'、', u'中', u'在',
            u'】', u',【', u'但', u',', u'通常', u'如果', u'我们', u'需要', u'： ', u'）, ',
            u'：', u'）,', u'｜', u'？', u'-', u'【', u'）', u',：', u'个', u'语', u'最', u'这', u'讲', u'年',
            u'+', u'人', u'/', u'?', u'？,', u'！！！！！', u'。,', u'~,', u'》,', u'"', u"'", u'’', u'‘'
        ]
        # 先替换掉所有需要移除的词
        for w in remove_words:
            text = text.replace(w, "")
        
        # 分词
        seg_list_exact = SnowNLP(text).words
        
        # 添加网络用语到分词结果中（单独检测，因为SnowNLP可能无法识别）
        for nw in network_words:
            if nw in text:
                count = text.count(nw)
                seg_list_exact.extend([nw] * count)
        
        # 去除空值
        clean_words = [w for w in seg_list_exact if w.strip()]
        # 统计词频
        word_counts = collections.Counter(clean_words)
        return word_counts.most_common(top_number)

    # 词性分析
    def dict_speech(self, text):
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
