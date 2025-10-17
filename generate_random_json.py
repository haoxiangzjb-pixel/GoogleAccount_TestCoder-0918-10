import json
import random
import string

def generate_random_filename():
    """生成一个随机文件名"""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"api_response_{random_string}.json"

def create_mock_api_response():
    """创建模拟API响应数据"""
    mock_data = {
        "status": "success",
        "data": {
            "users": [
                {
                    "id": 1,
                    "name": "张三",
                    "email": "zhangsan@example.com",
                    "age": 28,
                    "active": True
                },
                {
                    "id": 2,
                    "name": "李四",
                    "email": "lisi@example.com",
                    "age": 32,
                    "active": False
                },
                {
                    "id": 3,
                    "name": "王五",
                    "email": "wangwu@example.com",
                    "age": 24,
                    "active": True
                }
            ],
            "total_count": 3,
            "page": 1,
            "per_page": 10
        },
        "message": "数据获取成功",
        "timestamp": "2023-10-17T10:30:00Z"
    }
    return mock_data

def main():
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 创建模拟API响应数据
    api_response = create_mock_api_response()
    
    # 将数据写入JSON文件
    with open(filename, 'w', encoding='utf-8') as json_file:
        json.dump(api_response, json_file, ensure_ascii=False, indent=2)
    
    print(f"模拟API响应数据已保存到文件: {filename}")

if __name__ == "__main__":
    main()