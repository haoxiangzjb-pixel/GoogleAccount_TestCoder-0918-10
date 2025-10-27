#!/usr/bin/env python3
"""
Python脚本模拟Kotlin协程网络请求功能
演示如何使用异步编程发起网络请求并将结果保存到随机命名的.kt文件中
"""

import asyncio
import aiohttp
import json
import random
import time
from datetime import datetime
import os

async def fetch_data_from_network(session, url):
    """模拟网络请求"""
    print(f"发起网络请求到: {url}")
    try:
        async with session.get(url) as response:
            if response.status == 200:
                data = await response.text()
                print("网络请求成功!")
                return data
            else:
                raise Exception(f"HTTP请求失败，状态码: {response.status}")
    except Exception as e:
        print(f"网络请求失败: {e}")
        # 返回模拟数据
        return json.dumps({
            "status": "success",
            "data": {
                "message": "Hello from simulated network request!",
                "timestamp": int(time.time() * 1000),
                "randomValue": random.randint(1, 10000)
            },
            "headers": {
                "Content-Type": "application/json",
                "Server": "MockServer/1.0"
            }
        }, indent=2)

def save_data_to_random_kt_file(data):
    """保存数据到随机命名的.kt文件"""
    timestamp = int(time.time() * 1000)
    random_num = random.randint(1, 1000)
    filename = f"NetworkResponse_{timestamp}_{random_num}.kt"
    
    kt_content = f'''/**
 * Generated at {datetime.now()}
 * Network response saved from coroutine-based request
 */
object NetworkResponse {{
    const val DATA = """{data.replace('"""', r'\"\"\"')}"""
}}

fun main() {{
    println("网络响应数据:")
    println(NetworkResponse.DATA)
}}
'''
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(kt_content)
    
    print(f"数据已保存到: {os.path.abspath(filename)}")
    return os.path.abspath(filename)

async def main():
    print("开始执行协程网络请求模拟...")
    
    # 创建HTTP会话
    async with aiohttp.ClientSession() as session:
        try:
            # 发起网络请求
            url = "https://httpbin.org/get?demo=kotlin_coroutine"
            network_data = await fetch_data_from_network(session, url)
            
            # 保存到随机命名的.kt文件
            file_path = save_data_to_random_kt_file(network_data)
            
            print(f"成功保存网络响应到随机命名的.kt文件: {file_path}")
            
            # 显示生成的文件内容
            print("\n生成的文件内容:")
            print("-" * 50)
            with open(file_path, 'r', encoding='utf-8') as f:
                print(f.read())
            print("-" * 50)
            
        except Exception as e:
            print(f"执行过程中发生错误: {e}")

if __name__ == "__main__":
    # 运行异步主函数
    asyncio.run(main())
    print("脚本执行完成!")