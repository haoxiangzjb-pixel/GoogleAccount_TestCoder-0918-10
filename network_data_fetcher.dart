import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    var response = await http.get(Uri.parse(url));
    var responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成一个8位的随机字符串
  for (int i = 0; i < 8; i++) {
    int randomChar = random.nextInt(36); // 0-9 和 a-z
    if (randomChar < 10) {
      randomString += (randomChar + 48).toString(); // 0-9
    } else {
      randomString += String.fromCharCode(randomChar + 87); // a-z
    }
  }
  
  return '/workspace/${randomString}.dart';
}

/// 主函数示例
void main() async {
  // 示例：获取一个公开的API数据并保存
  try {
    String fileName = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('完成！数据保存在: $fileName');
  } catch (e) {
    print('主函数执行失败: $e');
  }
}