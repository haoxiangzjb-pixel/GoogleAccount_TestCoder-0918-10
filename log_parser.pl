#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate random filename
sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.txt\n";
    print "Example: $0 /path/to/logfile.txt 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = defined $ARGV[1] ? $ARGV[1] : 'error|Error|ERROR|failed|Failed|FAILED|critical|Critical|CRITICAL';

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    # Check if line matches the error pattern (case-insensitive)
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Print results
print "Log file: $log_file\n";
print "Error pattern used: $error_pattern\n";
print "Total errors found: $error_count\n";

if (@error_lines > 0) {
    print "\nFirst few error lines:\n";
    my $show_count = @error_lines < 10 ? @error_lines : 10;
    for my $i (0..$show_count-1) {
        print "  $error_lines[$i]\n";
    }
    
    if (@error_lines > 10) {
        print "  ... and " . (@error_lines - 10) . " more error lines\n";
    }
} else {
    print "\nNo errors found in the log file.\n";
}

# Generate random filename for the script
my $random_script_name = generate_random_name();
print "\nGenerating a new script with random name: $random_script_name\n";

# Create the new script file with the same functionality but as a template
open(my $new_fh, '>', $random_script_name) or die "Could not create file '$random_script_name': $!";

print $new_fh <<'SCRIPT_CONTENT';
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
SCRIPT_CONTENT

close($new_fh);

print "Successfully created the script: $random_script_name\n";
print "You can run it with: perl $random_script_name <log_file>\n";