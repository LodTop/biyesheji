import requests
import json

def get_chat(context_messages):
    # 申请KEY地址： https://platform.deepseek.com/api_keys
    API_KEY = "sk-fb8863de5d6f411cb5d45c872023f2fa"
    url = "https://api.deepseek.com/chat/completions"
    payload = json.dumps({
        "messages": context_messages,
        "model": "deepseek-chat",
        "frequency_penalty": 0.4,  # 增加频率惩罚，进一步避免重复词汇
        "max_tokens": 2048,
        "presence_penalty": 0.3,   # 增加存在惩罚，进一步增加多样性
        "response_format": {
            "type": "text"
        },
        "stop": None,
        "stream": False,
        "stream_options": None,
        "temperature": 0.9,        # 提高温度，增加创造性和原创性
        "top_p": 0.85,             # 调整top_p参数，平衡创造性和连贯性
        "tools": None,
        "tool_choice": "none",
        "logprobs": False,
        "top_logprobs": None
    })
    headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': f'Bearer {API_KEY}'
    }
    response = requests.request("POST", url, headers=headers, data=payload)
    return response.json().get('choices')[0].get('message').get('content')

if __name__ == '__main__':
    # 测试诗词生成
    context = [
        {"role": "system", "content": "你是一位精通中国古典诗词的大师，请根据用户要求创作诗词。"},
        {"role": "user", "content": "请写一首描写春天的五言绝句。"},
    ]
    print(get_chat(context))
