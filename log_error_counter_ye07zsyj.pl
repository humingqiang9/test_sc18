#!/usr/bin/perl
use strict;
use warnings;

# 检查命令行参数
if (@ARGV < 1) {
    die "用法: $0 <日志文件路径>\n";
}

my $log_file = $ARGV[0];

# 检查文件是否存在
unless (-e $log_file) {
    die "错误: 文件 '$log_file' 不存在\n";
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!\n";

my %error_counts;
my $total_errors = 0;

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp($line);
    
    # 匹配常见的错误模式 (可根据需要调整正则表达式)
    # 匹配包含 "ERROR", "FATAL", "CRITICAL" 等关键字的行
    if ($line =~ /\b(ERROR|FATAL|CRITICAL|FAIL|FAILURE)\b/i) {
        $total_errors++;
        
        # 提取错误类型或消息（这里简单提取第一个匹配的错误关键字）
        if ($line =~ /\b(ERROR|FATAL|CRITICAL|FAIL|FAILURE)\b/i) {
            my $error_type = uc($1);
            $error_counts{$error_type}++;
        }
    }
}

close($fh);

# 输出统计结果
print "=" x 50 . "\n";
print "日志文件错误统计报告\n";
print "=" x 50 . "\n";
print "分析的文件: $log_file\n";
print "总错误数: $total_errors\n";
print "-" x 50 . "\n";

if (%error_counts) {
    print "按类型分类:\n";
    foreach my $type (sort keys %error_counts) {
        printf "  %-15s: %d 次\n", $type, $error_counts{$type};
    }
} else {
    print "未发现已知类型的错误。\n";
}

print "=" x 50 . "\n";

exit 0;
