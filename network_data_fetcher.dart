import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入 http 包来执行网络请求
    // 注意：需要在 pubspec.yaml 中添加 http: ^0.13.5 依赖
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    var responseBody = await response.transform(utf8.decoder).join();
    httpClient.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    
    // 创建完整的文件路径
    String filePath = '$saveDirectory/$randomFileName';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('网络数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8个字符的随机字符串
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 使用示例函数
Future<void> example() async {
  try {
    // 示例：获取一个JSON API的数据
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件已保存至: $savedFilePath');
  } catch (e) {
    print('示例执行失败: $e');
  }
}

void main() async {
  await example();
}