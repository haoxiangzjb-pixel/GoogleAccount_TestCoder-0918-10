import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 获取网络数据并保存到随机命名的.dart文件中
/// [url] 是要获取数据的网络地址
/// [directory] 是保存文件的目录，默认为当前目录
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName.dart';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  // 生成8位随机字符作为文件名
  for (int i = 0; i < 8; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

// 示例使用
void main() async {
  // 示例：获取一个公开API的数据并保存
  try {
    // 这里使用JSONPlaceholder API作为示例
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
  
  // 另一个示例：获取GitHub API数据
  try {
    String url = 'https://api.github.com/users/octocat';
    String savedFilePath = await fetchAndSaveNetworkData(url, directory: '.');
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}