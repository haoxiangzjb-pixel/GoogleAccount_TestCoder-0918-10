import 'network_data_fetcher.dart';

void main() async {
  // 示例1：从JSONPlaceholder API获取文章数据
  try {
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String filePath = await fetchNetworkDataAndSave(url);
    print('文章数据已保存到: $filePath');
  } catch (e) {
    print('获取文章数据失败: $e');
  }

  // 示例2：从GitHub API获取用户信息
  try {
    String url = 'https://api.github.com/users/octocat';
    String filePath = await fetchNetworkDataAndSave(url, directory: '/workspace');
    print('用户信息已保存到: $filePath');
  } catch (e) {
    print('获取用户信息失败: $e');
  }

  // 示例3：从其他API获取数据
  try {
    String url = 'https://httpbin.org/json';
    String filePath = await fetchNetworkDataAndSave(url);
    print('响应数据已保存到: $filePath');
  } catch (e) {
    print('获取响应数据失败: $e');
  }
}