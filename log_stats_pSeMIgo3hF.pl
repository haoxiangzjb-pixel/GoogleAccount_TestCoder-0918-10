#!/usr/bin/perl
# Log Analysis Results
# Generated on Tue Oct 21 18:12:55 2025
# Source log file: sample.log
# Error pattern searched: ERROR
# Total errors found: 5

# Error lines found in the log:
# 2023-10-22 10:00:10 ERROR Database connection failed
# 2023-10-22 10:00:20 ERROR Connection timeout
# 2023-10-22 10:00:25 DEBUG Error handling complete
# 2023-10-22 10:00:35 ERROR Invalid user credentials
# 2023-10-22 10:00:45 ERROR Failed to process request

# Summary data
my $log_file_path = 'sample.log';
my $search_pattern = 'ERROR';
my $total_errors = 5;

print "Log file: $log_file_path\n";
print "Search pattern: $search_pattern\n";
print "Total errors found: $total_errors\n";
