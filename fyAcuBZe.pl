#!/usr/bin/perl
use strict;
use warnings;

# This is a randomly generated Perl script for log parsing
# It counts the number of error occurrences in a log file

sub count_errors_in_log {
    my ($log_file, $pattern) = @_;
    $pattern = 'error|Error|ERROR|failed|Failed|FAILED|critical|Critical|CRITICAL' unless defined $pattern;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $count = 0;
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /($pattern)/i) {
            $count++;
        }
    }
    
    close($fh);
    return $count;
}

# Example usage:
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [error_pattern]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $pattern = $ARGV[1];

my $error_count = count_errors_in_log($log_file, $pattern);
print "Found $error_count error(s) in log file: $log_file\n";
