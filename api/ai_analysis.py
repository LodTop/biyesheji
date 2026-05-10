import json
from django.http import StreamingHttpResponse
from rest_framework.views import APIView
import requests


class AiAnalysis(APIView):
    authentication_classes = []

    def post(self, request):
        analysis_data = request.data.get('analysis_data', '')

        API_KEY = "sk-fb8863de5d6f411cb5d45c872023f2fa"
        url = "https://api.deepseek.com/chat/completions"

        messages = [
            {
                "role": "system",
                "content": "你是一位专业的B站数据分析师，擅长从弹幕数据和视频数据中提取有价值的洞察和建议。请使用Markdown格式输出分析结果，包括标题、列表、加粗等格式使内容更易读。"
            },
            {
                "role": "user",
                "content": f"请根据以下B站弹幕和视频数据分析结果，给出专业的分析建议和洞察：\n\n{analysis_data}\n\n请从以下几个维度进行深度分析：\n1. 数据概况总结\n2. 情感分析洞察\n3. 内容趋势分析\n4. 用户行为特征\n5. 改进建议与策略\n\n请用Markdown格式输出，使用标题、列表、加粗等格式使内容更易读。"
            }
        ]

        payload = {
            "messages": messages,
            "model": "deepseek-chat",
            "frequency_penalty": 0.4,
            "max_tokens": 2048,
            "presence_penalty": 0.3,
            "stream": True,
            "temperature": 0.9,
            "top_p": 0.85,
        }

        headers = {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization': f'Bearer {API_KEY}'
        }

        def event_stream():
            try:
                resp = requests.post(url, headers=headers, json=payload, stream=True)
                for line in resp.iter_lines():
                    if line:
                        decoded_line = line.decode('utf-8')
                        if decoded_line.startswith('data: '):
                            data = decoded_line[6:]
                            if data.strip() == '[DONE]':
                                yield 'data: [DONE]\n\n'
                                break
                            try:
                                json_data = json.loads(data)
                                choices = json_data.get('choices', [])
                                if choices:
                                    content = choices[0].get('delta', {}).get('content', '')
                                    if content:
                                        yield f'data: {json.dumps({"content": content}, ensure_ascii=False)}\n\n'
                            except json.JSONDecodeError:
                                continue
            except Exception as e:
                yield f'data: {json.dumps({"error": str(e)}, ensure_ascii=False)}\n\n'

        response = StreamingHttpResponse(event_stream(), content_type='text/event-stream')
        response['Cache-Control'] = 'no-cache'
        response['X-Accel-Buffering'] = 'no'
        return response
