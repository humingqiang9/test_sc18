#!/usr/bin/perl
use strict;
use warnings;

# 日志分析统计结果
# 生成时间: Tue Oct 28 12:53:09 2025

# 统计数据
my $error_count = 3;
my $warning_count = 2;
my $info_count = 4;

# 错误详情
my @error_lines = (
    "2023-10-01 10:05:23 ERROR Database connection failed",
    "2023-10-01 10:12:34 ERROR Invalid user credentials",
    "2023-10-01 10:20:17 ERROR Failed to send email notification",
);

# 打印结果
print "日志分析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "信息数量: $info_count\n";
print "\n错误详情:\n";
for my $error (\2023-10-01 10:05:23 ERROR Database connection failed 2023-10-01 10:12:34 ERROR Invalid user credentials 2023-10-01 10:20:17 ERROR Failed to send email notification) {
    print "  $error\n";
}
