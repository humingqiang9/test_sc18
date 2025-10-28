# Dart 网络数据获取示例

这个项目演示了如何使用Dart异步函数获取网络数据并保存到随机命名的.dart文件中。

## 主要功能

- `fetchAndSaveNetworkData(url)`: 异步获取指定URL的数据并保存到随机命名的.dart文件
- 随机文件名生成，格式为：`timestamp_randomstring.dart`
- 包含错误处理和超时设置

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步网络请求和文件保存功能
- `1761656340153_UEX4KV4PVD.dart`: 示例输出文件，包含从GitHub API获取的数据

## 使用方法

```bash
dart network_data_fetcher.dart
```

该程序会从网络获取数据并保存到随机命名的.dart文件中。