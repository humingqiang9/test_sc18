import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    HttpClient client = HttpClient();
    
    // 设置请求超时
    client.connectionTimeout = Duration(seconds: 10);
    
    // 发起HTTP GET请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } on SocketException catch (e) {
    print('网络连接错误: $e');
    rethrow;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${DateTime.now().millisecondsSinceEpoch}_$randomString.dart';
}

/// 使用示例
void main() async {
  try {
    // 示例：获取一个公开API的数据并保存
    String fileName = await fetchAndSaveNetworkData('https://api.github.com');
    print('成功保存数据到: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}