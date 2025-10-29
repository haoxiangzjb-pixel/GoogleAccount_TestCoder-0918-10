#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR:/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];
my ($error_count, $error_lines_ref) = count_errors($log_file);

print "Total errors found: $error_count\n";
print "Error details:\n";
foreach my $error_line (@$error_lines_ref) {
    print "  $error_line\n";
}

# Write results to a file
my $output_file = "error_summary_" . int(rand(10000)) . ".txt";
open(my $out_fh, '>', $output_file) or die "Could not create output file: $!";
print $out_fh "Log file: $log_file\n";
print $out_fh "Total errors found: $error_count\n";
print $out_fh "Error details:\n";
foreach my $error_line (@$error_lines_ref) {
    print $out_fh "  $error_line\n";
}
close($out_fh);

print "\nResults saved to: $output_file\n";
