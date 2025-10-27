#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $random_string = "";
    my @chars = ("a".."z", "A".."Z", "0".."9");
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    return "log_stats_$random_string.pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [search_pattern]\n";
    print "Example: $0 /path/to/logfile.log\n";
    print "Default pattern is 'error' (case insensitive)\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $search_pattern = defined $ARGV[1] ? $ARGV[1] : "error";

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist!\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    # Case insensitive search for the pattern
    if (lc($line) =~ lc($search_pattern)) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Generate a random filename for the output
my $output_file = generate_random_filename();

# Write the statistics to the output file
open(my $out_fh, '>', $output_file) or die "Could not create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Log parsing statistics\n";
print $out_fh "# Source log file: $log_file\n";
print $out_fh "# Search pattern: $search_pattern\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";

print $out_fh "# Total errors found: $error_count\n";
print $out_fh "my \$error_count = $error_count;\n\n";

print $out_fh "# Error lines found:\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # Escape special characters in the error line for Perl string
    $error_line =~ s/\\/\\\\/g;  # Escape backslashes
    $error_line =~ s/\"/\\\"/g;  # Escape double quotes
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# Print statistics\n";
print $out_fh "print \"Total errors found: \$error_count\\n\";\n";
print $out_fh "print \"Error lines:\\n\";\n";
print $out_fh "foreach my \$line (\@error_lines) {\n";
print $out_fh "    print \"  \$line\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Log parsing completed!\n";
print "Found $error_count error(s) matching pattern '$search_pattern'\n";
print "Statistics saved to: $output_file\n";