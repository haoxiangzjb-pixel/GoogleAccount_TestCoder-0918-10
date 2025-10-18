#!/usr/bin/perl
use strict;
use warnings;

# Generated script to parse log files and count error occurrences

sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    open my $fh, '<', $log_file or die "Cannot open log file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for error patterns (case-insensitive)
        if ($line =~ /error|exception|fatal|critical|warning/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close $fh;
    
    return ($error_count, \@error_lines);
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file>\n";
    print "Example: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Parse the log file
my ($error_count, $error_lines) = parse_log_file($log_file);

# Print results to console
print "Log file: $log_file\n";
print "Total errors found: $error_count\n";
print "\nError lines:\n";
foreach my $line (@$error_lines) {
    print "  $line\n";
}

