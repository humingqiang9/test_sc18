# Dart 网络数据获取器

这是一个Dart命令行应用程序，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- 异步获取网络数据
- 将数据保存到随机命名的.dart文件
- 错误处理机制

## 依赖

此项目需要以下依赖：

```yaml
dependencies:
  http: ^0.13.5
```

## 使用方法

1. 确保已安装Dart SDK
2. 在项目根目录运行 `dart pub get` 安装依赖
3. 运行 `dart network_data_fetcher.dart` 执行程序

## 主要函数

`fetchNetworkDataAndSave(String url)` - 异步获取指定URL的数据并保存到随机命名的.dart文件中

## 文件说明

- `network_data_fetcher.dart` - 主程序文件
- `pubspec.yaml` - 项目配置文件