import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http包获取网络数据
    HttpClient client = HttpClient();
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();

    // 检查响应状态
    if (response.statusCode != 200) {
      throw Exception('网络请求失败，状态码: ${response.statusCode}');
    }

    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '/workspace/$randomFileName.dart';

    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);

    print('网络数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return randomString;
}

// 示例使用
void main() async {
  // 示例：获取JSONPlaceholder API的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件已成功保存: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}