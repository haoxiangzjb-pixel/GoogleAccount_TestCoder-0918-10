import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在获取网络数据: $url');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = generateRandomFileName();
      
      // 保存数据到随机命名的.dart文件
      File file = File('/workspace/$randomFileName');
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10位随机字符串作为文件名
  String randomString = String.fromCharCodes(
    Iterable.generate(10, (_) => chars.codeUnitAt(random.nextInt(chars.length))),
  );
  
  return '${randomString}.dart';
}

/// 主函数示例 - 展示多次调用
void main() async {
  // 示例：获取多个不同的API数据
  List<String> urls = [
    'https://jsonplaceholder.typicode.com/posts/1',
    'https://jsonplaceholder.typicode.com/posts/2',
    'https://jsonplaceholder.typicode.com/users/1',
    'https://jsonplaceholder.typicode.com/users/2',
  ];
  
  print('开始获取网络数据并保存到随机命名的.dart文件...');
  
  for (int i = 0; i < urls.length; i++) {
    try {
      String fileName = await fetchAndSaveNetworkData(urls[i]);
      print('[$i] 完成！数据已保存到文件: $fileName\n');
    } catch (e) {
      print('[$i] 操作失败: $e\n');
    }
  }
  
  print('所有操作完成！');
}