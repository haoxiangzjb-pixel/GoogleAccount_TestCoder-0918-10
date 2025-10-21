#!/usr/bin/perl
# Log Analysis Results
# Generated on Tue Oct 21 18:12:57 2025
# Source log file: sample.log
# Error pattern searched: DEBUG
# Total errors found: 3

# Error lines found in the log:
# 2023-10-22 10:00:05 DEBUG Processing request
# 2023-10-22 10:00:25 DEBUG Error handling complete
# 2023-10-22 10:00:40 DEBUG User authentication failed

# Summary data
my $log_file_path = 'sample.log';
my $search_pattern = 'DEBUG';
my $total_errors = 3;

print "Log file: $log_file_path\n";
print "Search pattern: $search_pattern\n";
print "Total errors found: $total_errors\n";
