import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 生成随机文件名
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  final random = Random();
  final nameLength = 8 + random.nextInt(8); // 8-15 个字符
  
  String randomName = List.generate(nameLength, (index) => chars[random.nextInt(chars.length)]).join();
  return '${randomName}.dart';
}

/// 异步获取网络数据并保存到随机命名的 .dart 文件
/// 
/// [url] - 要获取数据的 URL 地址
/// [saveDirectory] - 保存文件的目录路径，默认为当前目录
/// 
/// 返回保存的文件路径
Future<String> fetchAndSaveData(String url, {String saveDirectory = '.'}) async {
  try {
    // 确保保存目录存在
    final directory = Directory(saveDirectory);
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
    
    // 发起 HTTP GET 请求获取网络数据
    print('正在从 $url 获取数据...');
    final response = await http.get(Uri.parse(url)).timeout(
      const Duration(seconds: 30),
      onTimeout: () {
        throw TimeoutException('请求超时，服务器响应时间过长');
      },
    );
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      final fileName = generateRandomFileName();
      final filePath = '$saveDirectory/$fileName';
      
      // 将数据保存到文件
      final file = File(filePath);
      await file.writeAsString(response.body, encoding: utf8);
      
      print('数据已成功保存到: $filePath');
      print('文件大小: ${await file.length()} 字节');
      
      return filePath;
    } else {
      throw HttpException('HTTP 错误: ${response.statusCode} - ${response.reasonPhrase}');
    }
  } on SocketException catch (e) {
    print('网络连接错误: ${e.message}');
    rethrow;
  } on TimeoutException catch (e) {
    print('请求超时: ${e.message}');
    rethrow;
  } on FormatException catch (e) {
    print('URL 格式错误: ${e.message}');
    rethrow;
  } catch (e) {
    print('发生未知错误: $e');
    rethrow;
  }
}

/// 示例：获取 JSON 数据并保存
Future<void> exampleUsage() async {
  try {
    // 示例：从 JSONPlaceholder API 获取数据
    final url = 'https://jsonplaceholder.typicode.com/posts/1';
    
    print('=== 开始获取网络数据 ===');
    final savedPath = await fetchAndSaveData(url);
    print('=== 操作完成 ===');
    
    // 读取并显示保存的内容
    final savedFile = File(savedPath);
    final content = await savedFile.readAsString();
    print('\n保存的内容预览:');
    print(content.substring(0, min(content.length, 200)));
    
  } catch (e) {
    print('操作失败: $e');
  }
}

// 辅助函数
int min(int a, int b) => a < b ? a : b;

void main() async {
  await exampleUsage();
}
