import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] 网络请求的URL
/// [directory] 保存文件的目录，默认为当前工作目录
/// 返回生成的文件路径
Future<String> fetchNetworkDataAndSave(String url, {String directory = '.'}) async {
  try {
    // 创建HttpClient实例
    HttpClient client = HttpClient();
    
    // 发起GET请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $filePath');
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
  
  // 生成10位随机字符作为文件名
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return 'data_$randomString';
}

/// 示例使用
void main() async {
  // 示例：获取一个JSON API的数据
  try {
    // 使用一个公共API作为示例
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchNetworkDataAndSave(url);
    print('成功保存文件: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}

// 注意：HttpClient是dart:io库的一部分，我们已经在顶部导入了
// 无需额外定义，直接使用即可