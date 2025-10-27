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

# 函数：解析日志并统计错误
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        die "日志文件 $log_file 不存在!\n";
    }
    
    my %error_counts = ();
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 检查是否包含错误关键词（不区分大小写）
        if ($line =~ /error|exception|critical|fatal|fail/i) {
            $total_errors++;
            
            # 尝试提取错误类型
            if ($line =~ /error[:\s-]*(\w+)/i) {
                my $error_type = $1;
                $error_counts{$error_type}++;
            } elsif ($line =~ /(error|exception|critical|fatal|fail)/i) {
                my $error_type = $1;
                $error_counts{ucfirst(lc($error_type))}++;
            } else {
                $error_counts{'Unknown'}++;
            }
        }
    }
    
    close($fh);
    
    return ($total_errors, \%error_counts);
}

# 主程序
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径>\n";
        print "示例: $0 /path/to/logfile.log\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    
    print "正在解析日志文件: $log_file\n";
    
    # 解析日志并统计错误
    my ($total_errors, $error_counts) = parse_log_and_count_errors($log_file);
    
    print "\n统计结果:\n";
    print "总错误数: $total_errors\n";
    print "各类型错误统计:\n";
    
    foreach my $error_type (sort keys %$error_counts) {
        print "  $error_type: $error_counts->{$error_type}\n";
    }
    
    # 生成随机文件名
    my $random_filename = generate_random_filename();
    print "\n将结果保存到随机命名的Perl脚本: $random_filename\n";
    
    # 创建输出脚本
    open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 $random_filename: $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 日志解析结果\n";
    print $out_fh "# 源日志文件: $log_file\n";
    print $out_fh "# 解析时间: " . localtime() . "\n\n";
    
    print $out_fh "# 总错误数\n";
    print $out_fh "our \$TOTAL_ERRORS = $total_errors;\n\n";
    
    print $out_fh "# 各类型错误统计\n";
    print $out_fh "our \%ERROR_COUNTS = (\n";
    foreach my $error_type (sort keys %$error_counts) {
        print $out_fh "    '$error_type' => $error_counts->{$error_type},\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印统计结果的函数\n";
    print $out_fh "sub print_statistics {\n";
    print $out_fh "    print \"日志统计结果:\\n\";\n";
    print $out_fh "    print \"总错误数: \$TOTAL_ERRORS\\n\";\n";
    print $out_fh "    print \"各类型错误统计:\\n\";\n";
    print $out_fh "    for my \$type (sort keys \%ERROR_COUNTS) {\n";
    print $out_fh "        print \"  \$type: \$ERROR_COUNTS{\$type}\\n\";\n";
    print $out_fh "    }\n";
    print $out_fh "}\n\n";
    
    print $out_fh "# 如果直接运行此脚本，则打印统计结果\n";
    print $out_fh "if (!caller) {\n";
    print $out_fh "    print_statistics();\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "脚本已成功保存到: $random_filename\n";
}

# 运行主程序
main();

__END__

=head1 NAME

log_parser.pl - 解析日志文件并统计错误次数

=head1 SYNOPSIS

    perl log_parser.pl <日志文件路径>

=head1 DESCRIPTION

这个脚本会解析指定的日志文件，统计其中包含错误信息的行数，
并生成一个包含统计结果的随机命名Perl脚本。

=head1 FEATURES

- 识别多种错误关键词 (error, exception, critical, fatal, fail)
- 按错误类型进行分类统计
- 生成可重用的Perl模块包含统计结果
- 随机命名输出文件以避免冲突

=cut