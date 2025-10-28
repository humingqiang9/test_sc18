#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return "log_stats_$random_name.pl";
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误次数
my $error_count = 0;
my $warning_count = 0;
my $info_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 统计不同类型的日志条目
    if ($line =~ /error|ERROR|Error/i) {
        $error_count++;
        push @error_lines, $line;
    } elsif ($line =~ /warning|WARNING|Warning/i) {
        $warning_count++;
    } elsif ($line =~ /info|INFO|Info/i) {
        $info_count++;
    }
}

close($fh);

# 输出统计结果到控制台
print "日志分析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "信息数量: $info_count\n";

if (@error_lines > 0) {
    print "\n错误详情:\n";
    for my $error_line (@error_lines) {
        print "  $error_line\n";
    }
}

# 生成随机命名的输出文件
my $output_file = generate_random_filename();

# 创建包含统计结果的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 日志分析统计结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";

print $out_fh "# 统计数据\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$info_count = $info_count;\n\n";

print $out_fh "# 错误详情\n";
print $out_fh "my \@error_lines = (\n";
for my $error_line (@error_lines) {
    print $out_fh "    \"" . escape_string($error_line) . "\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印结果\n";
print $out_fh "print \"日志分析结果:\\n\";\n";
print $out_fh "print \"错误数量: \$error_count\\n\";\n";
print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
print $out_fh "print \"信息数量: \$info_count\\n\";\n";
print $out_fh "print \"\\n错误详情:\\n\";\n";
print $out_fh "for my \$error (\@error_lines) {\n";
print $out_fh "    print \"  \$error\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\n统计结果已保存到: $output_file\n";

# 辅助函数：转义字符串中的特殊字符
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # 转义反斜杠
    $str =~ s/"/\\"/g;    # 转义双引号
    return $str;
}