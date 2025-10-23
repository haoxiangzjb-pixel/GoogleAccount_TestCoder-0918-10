import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 发送HTTP GET请求
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 获取响应内容
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $randomFileName');
      
      return randomFileName;
    } else {
      throw HttpException('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = String.fromCharCodes(
    Iterable.generate(
      10, 
      (_) => chars.codeUnitAt(random.nextInt(chars.length))
    )
  );
  
  return '/workspace/${randomString}.dart';
}

/// 使用示例
void main() async {
  // 示例：获取JSONPlaceholder API的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('文件创建成功: $fileName');
    
    // 验证文件是否创建成功
    File file = File(fileName);
    if (await file.exists()) {
      print('文件大小: ${await file.length()} 字节');
    }
  } catch (e) {
    print('执行失败: $e');
  }
}