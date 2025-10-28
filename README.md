# 日志解析器

这个Perl脚本用于解析日志文件并统计错误次数。

## 功能

- 解析指定的日志文件
- 统计不同类型的错误（ERROR, EXCEPTION, FATAL, CRITICAL, WARNING等）
- 将统计结果保存到一个随机命名的.pl文件中
- 生成的文件包含原始统计数据和用于显示统计信息的代码

## 使用方法

```bash
perl log_parser.pl <log_file_path>
```

例如：
```bash
perl log_parser.pl /path/to/your/logfile.log
```

## 输出

脚本会：
1. 在控制台显示错误统计信息
2. 创建一个随机命名的.pl文件（如 `XYL0gSwaqA.pl`），其中包含：
   - 统计数据的Perl哈希结构
   - 用于显示统计信息的代码
   - 原始日志文件的路径和生成时间

## 脚本特点

- 使用正则表达式匹配错误模式
- 不区分大小写
- 生成可执行的Perl文件
- 包含错误处理机制