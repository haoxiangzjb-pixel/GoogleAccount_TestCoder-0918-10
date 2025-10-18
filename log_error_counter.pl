#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Script to parse log files and count error occurrences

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
    print "Usage: $0 <log_file> [output_file]\n";
    print "Example: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || '';

# Generate a random output filename if not provided
if ($output_file eq '') {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    $output_file = "log_parser_$random_string.pl";
}

# Parse the log file
my ($error_count, $error_lines) = parse_log_file($log_file);

# Print results to console
print "Log file: $log_file\n";
print "Total errors found: $error_count\n";
print "\nError lines:\n";
foreach my $line (@$error_lines) {
    print "  $line\n";
}

# Write the parser script to the random-named file
open my $out_fh, '>', $output_file or die "Cannot create output file '$output_file': $!";

print $out_fh <<'EOF';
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

EOF

close $out_fh;

print "\nGenerated parser script saved to: $output_file\n";