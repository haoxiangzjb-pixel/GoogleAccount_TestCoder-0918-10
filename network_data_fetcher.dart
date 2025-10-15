import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      final random = Random();
      final randomFileName = 'data_${random.nextInt(100000)}.dart';
      
      // 确定保存目录
      final saveDirectory = directory ?? Directory.current.path;
      final filePath = '$saveDirectory/$randomFileName';
      
      // 创建文件并写入数据
      final file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败: ${response.statusCode}');
    }
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

void main() async {
  // 示例：获取 JSONPlaceholder API 的数据
  const apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    final savedFilePath = await fetchAndSaveNetworkData(apiUrl);
    print('完成！文件保存在: $savedFilePath');
  } catch (e) {
    print('执行过程中出现错误: $e');
  }
  
  // 您也可以尝试获取其他类型的网络数据
  // 例如：获取 GitHub API 数据
  // await fetchAndSaveNetworkData('https://api.github.com/users/octocat');
}