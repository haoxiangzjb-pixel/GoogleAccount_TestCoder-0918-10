#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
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

# 统计错误计数
my %error_count = ();
my $total_errors = 0;

while (my $line = <$fh>) {
    chomp $line;
    
    # 查找包含错误的行（可以是ERROR, FATAL, EXCEPTION等）
    if ($line =~ /(ERROR|FATAL|EXCEPTION|CRITICAL)/i) {
        $total_errors++;
        
        # 提取错误类型（可以是ERROR, FATAL等）
        if ($line =~ /(ERROR|FATAL|EXCEPTION|CRITICAL)/i) {
            my $error_type = uc($1);
            $error_count{$error_type}++;
        }
    }
}

close($fh);

# 创建结果哈希
my %result = (
    'total_errors' => $total_errors,
    'error_types' => \%error_count
);

# 生成随机文件名
my $output_file = generate_random_filename();

# 写入结果到随机命名的.pl文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 从日志文件 '$log_file' 解析的错误统计结果\n\n";
print $out_fh "my \%error_stats = (\n";
print $out_fh "    total_errors => $result{'total_errors'},\n";
print $out_fh "    error_types => {\n";

foreach my $type (keys %{$result{'error_types'}}) {
    print $out_fh "        '$type' => $result{'error_types'}->{$type},\n";
}

print $out_fh "    }\n";
print $out_fh ");\n\n";
print $out_fh "# 打印统计结果\n";
print $out_fh "print \"总错误数: \$error_stats{total_errors}\\n\";\n";
print $out_fh "print \"各类型错误统计:\\n\";\n";
print $out_fh "foreach my \$type (keys \%{\$error_stats{error_types}}) {\n";
print $out_fh "    print \"  \$type: \$error_stats{error_types}->{\$type}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "错误统计已保存到文件: $output_file\n";
print "总错误数: $result{'total_errors'}\n";
print "各类型错误统计:\n";
foreach my $type (keys %{$result{'error_types'}}) {
    print "  $type: $result{'error_types'}->{$type}\n";
}