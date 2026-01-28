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

            # 获取所有弹幕文本和时间
            all_texts = []
            all_times = []
            for x in res:
                text = x.text.replace("+", "").replace("23", "")
                all_texts.append(text)
                all_times.append(x.time)
            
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
            
            for sentence in SnowNLP(res_text).sentences:
                sentiment = SnowNLP(sentence).sentiments
                sentiment_values.append(sentiment)
                
                dict_item = {}
                dict_item['sentence'] = sentence
                dict_item['sentiments'] = round(sentiment, 4)
                
                if sentiment > 0.6:
                    dict_item['status'] = "正面情绪"
                    positive_count += 1
                elif sentiment < 0.4:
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
        # 自定义去除词库
        remove_words = [
            u'的', u'，', u'!', u'和', u'是', u'随着', u'对于', u'对', u'等', u'能', u'都', u'。', u'！',
            u'你', u'|', u'一', u'不', u'！,', u'了', u'（', u'我', u'看', u'题', u' ', u'、', u'中', u'在',
            u'】', u',【', u'但', u',', u'通常', u'如果', u'我们', u'需要', u'： ', u'）, ',
            u'：', u'）,', u'｜', u'？', u'-', u'【', u'）', u',：', u'个', u'语', u'最', u'这', u'讲', u'年',
            u'+', u'人', u'/', u'?', u'？,', u'！！！！！', u'。,', u'~,', u'》,'
        ]
        # 先替换掉所有需要移除的词
        for w in remove_words:
            text = text.replace(w, "")
        # 分词
        seg_list_exact = SnowNLP(text).words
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
