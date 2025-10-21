#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return "log_stats_$random_string.pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.log\n";
    print "Default error pattern is 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'ERROR';

# Check if log file exists
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Check if log file is readable
if (!-r $log_file) {
    print "Error: Cannot read log file '$log_file'.\n";
    exit 1;
}

# Count errors in the log file
my $error_count = 0;
my @error_lines = ();

open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Generate random filename
my $output_file = generate_random_filename();

# Write the results to the random-named Perl file
open(my $out_fh, '>', $output_file) or die "Cannot create '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated on " . localtime() . "\n";
print $out_fh "# Source log file: $log_file\n";
print $out_fh "# Error pattern searched: $error_pattern\n";
print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "# Error lines found in the log:\n";
foreach my $error_line (@error_lines) {
    print $out_fh "# $error_line\n";
}

print $out_fh "\n# Summary data\n";
print $out_fh "my \$log_file_path = '$log_file';\n";
print $out_fh "my \$search_pattern = '$error_pattern';\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "\nprint \"Log file: \$log_file_path\\n\";\n";
print $out_fh "print \"Search pattern: \$search_pattern\\n\";\n";
print $out_fh "print \"Total errors found: \$total_errors\\n\";\n";

close($out_fh);

print "Log analysis completed!\n";
print "Found $error_count error(s) matching pattern '$error_pattern'\n";
print "Results saved to: $output_file\n";

# If user wants to see the first few errors
if (@error_lines > 0) {
    print "\nFirst few error lines:\n";
    my $show_count = @error_lines < 5 ? @error_lines : 5;
    for my $i (0..$show_count-1) {
        print "  $error_lines[$i]\n";
    }
    if (@error_lines > 5) {
        print "  ... and " . (@error_lines - 5) . " more error lines\n";
    }
}