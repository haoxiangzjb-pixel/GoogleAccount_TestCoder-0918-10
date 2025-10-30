#!/usr/bin/perl
# Error statistics generated from log file: /workspace/test.log
# Generated on: Thu Oct 30 16:10:51 2025

my $total_errors = 5;
my %error_stats = (
    'Database connection failed' => 3,
    'File not found' => 1,
    'Invalid credentials' => 1,
);

# Print the statistics
print "Log File: /workspace/test.log\n";
print "Total Errors Found: $total_errors\n";
print "\nError Details:\n";
print "-" x 50 . "\n";
for my $error_msg (sort keys %error_stats) {
    printf "%-30s : %d\n", $error_msg, $error_stats{$error_msg};
}
