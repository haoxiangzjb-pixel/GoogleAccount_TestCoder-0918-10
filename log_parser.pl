#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return "log_stats_$random_string.pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

# Hash to store error statistics
my %error_stats = ();
my $total_errors = 0;

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    
    # Look for lines containing "ERROR"
    if ($line =~ /ERROR/) {
        $total_errors++;
        
        # Extract the error message (everything after "ERROR")
        if ($line =~ /ERROR\s+(.+)/) {
            my $error_msg = $1;
            $error_stats{$error_msg}++;
        } else {
            # If no specific error message, count as generic error
            $error_stats{"Generic ERROR"}++;
        }
    }
}

close($fh);

# Print statistics to console
print "Log File: $log_file\n";
print "Total Errors Found: $total_errors\n";
print "\nError Details:\n";
print "-" x 50 . "\n";

for my $error_msg (sort keys %error_stats) {
    printf "%-30s : %d\n", $error_msg, $error_stats{$error_msg};
}

# Generate a random filename for the output file
my $output_file = generate_random_filename();

# Write the statistics to the random-named Perl file
open(my $out_fh, '>', $output_file) or die "Cannot create '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Error statistics generated from log file: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "my \$total_errors = $total_errors;\n";
print $out_fh "my \%error_stats = (\n";

for my $error_msg (sort keys %error_stats) {
    my $count = $error_stats{$error_msg};
    print $out_fh "    '$error_msg' => $count,\n";
}
print $out_fh ");\n\n";
print $out_fh "# Print the statistics\n";
print $out_fh "print \"Log File: $log_file\\n\";\n";
print $out_fh "print \"Total Errors Found: \$total_errors\\n\";\n";
print $out_fh "print \"\\nError Details:\\n\";\n";
print $out_fh "print \"-\" x 50 . \"\\n\";\n";
print $out_fh "for my \$error_msg (sort keys \%error_stats) {\n";
print $out_fh "    printf \"%-30s : %d\\n\", \$error_msg, \$error_stats{\$error_msg};\n";
print $out_fh "}\n";

close($out_fh);

print "\nStatistics saved to: $output_file\n";