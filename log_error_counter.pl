#!/usr/bin/env perl

use strict;
use warnings;
use File::Basename;
use Time::Piece;

# 检查命令行参数
if (@ARGV < 1) {
    die "用法: $0 <日志文件路径> [模式]\n" .
        "模式: error - 统计包含'ERROR'的行(默认)\n" .
        "       warn  - 统计包含'WARN'的行\n" .
        "       all   - 统计所有异常行\n";
}

my $logfile = $ARGV[0];
my $mode = @ARGV > 1 ? lc($ARGV[1]) : 'error';

# 验证文件是否存在
unless (-f $logfile) {
    die "错误: 文件 '$logfile' 不存在\n";
}

# 统计变量
my %error_count;
my $total_errors = 0;
my $total_lines = 0;

# 打开日志文件
open(my $fh, '<', $logfile) or die "无法打开文件 '$logfile': $!\n";

print "正在分析日志文件: $logfile\n";
print "统计模式: $mode\n";
print "-" x 50 . "\n";

# 读取每一行
while (my $line = <$fh>) {
    $total_lines++;
    
    my $is_error = 0;
    
    # 根据模式判断是否为错误
    if ($mode eq 'error') {
        $is_error = (lc($line) =~ /error/);
    } elsif ($mode eq 'warn') {
        $is_error = (lc($line) =~ /warn|warning/);
    } elsif ($mode eq 'all') {
        $is_error = (lc($line) =~ /error|warn|exception|fatal|critical/);
    }
    
    if ($is_error) {
        $total_errors++;
        
        # 提取时间戳(假设格式包含日期时间)
        if ($line =~ /\[(\d{4}-\d{2}-\d{2}\s+\d{2}:\d{2}:\d{2})\]/) {
            my $timestamp = $1;
            $error_count{$timestamp}++;
        } elsif ($line =~ /^(\d{4}-\d{2}-\d{2}\s+\d{2}:\d{2}:\d{2})/) {
            my $timestamp = $1;
            $error_count{$timestamp}++;
        } else {
            # 使用未知时间
            $error_count{'UNKNOWN'}++;
        }
    }
}

close($fh);

# 输出统计结果
print "\n统计结果:\n";
print "=" x 50 . "\n";
print "总行数: $total_lines\n";
print "错误/异常行数: $total_errors\n";
print "错误率: " . sprintf("%.2f%%", ($total_errors/$total_lines)*100) . "\n";
print "=" x 50 . "\n\n";

# 按时间排序输出
print "按时间分布的错误统计:\n";
print "-" x 50 . "\n";

my $tp = Time::Piece->new;
my @sorted_times = sort {
    $a eq 'UNKNOWN' ? 1 : 
    ($b eq 'UNKNOWN' ? -1 : 
     ($a cmp $b))
} keys %error_count;

foreach my $time (@sorted_times) {
    my $count = $error_count{$time};
    my $display_time = ($time eq 'UNKNOWN') ? '未知时间' : $time;
    print sprintf("%-25s : %5d 次\n", $display_time, $count);
}

print "\n" . "=" x 50 . "\n";

# 生成随机文件名
my $random_name = generate_random_filename();
print "结果已保存到: $random_name\n";

# 保存统计信息到文件
save_statistics($random_name, \%error_count, $total_lines, $total_errors, $mode);

sub generate_random_filename {
    my $timestamp = localtime->strftime('%Y%m%d_%H%M%S');
    my $random_suffix = int(rand(9000)) + 1000;
    return "log_analysis_${timestamp}_${random_suffix}.txt";
}

sub save_statistics {
    my ($filename, $error_count_ref, $total_lines, $total_errors, $mode) = @_;
    
    open(my $out_fh, '>', $filename) or die "无法创建文件 '$filename': $!\n";
    
    print $out_fh "日志分析报告\n";
    print $out_fh "=" x 60 . "\n";
    print $out_fh "分析时间: " . localtime->strftime('%Y-%m-%d %H:%M:%S') . "\n";
    print $out_fh "日志文件: $logfile\n";
    print $out_fh "统计模式: $mode\n";
    print $out_fh "总行数: $total_lines\n";
    print $out_fh "错误/异常行数: $total_errors\n";
    print $out_fh "错误率: " . sprintf("%.2f%%", ($total_errors/$total_lines)*100) . "\n";
    print $out_fh "=" x 60 . "\n\n";
    
    print $out_fh "按时间分布的错误统计:\n";
    print $out_fh "-" x 60 . "\n";
    
    my @sorted_times = sort {
        $a eq 'UNKNOWN' ? 1 : 
        ($b eq 'UNKNOWN' ? -1 : 
         ($a cmp $b))
    } keys %$error_count_ref;
    
    foreach my $time (@sorted_times) {
        my $count = $error_count_ref->{$time};
        my $display_time = ($time eq 'UNKNOWN') ? '未知时间' : $time;
        print $out_fh sprintf("%-25s : %5d 次\n", $display_time, $count);
    }
    
    close($out_fh);
}

print "\n分析完成！\n";