#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text to analyze - in a real scenario this could come from a file or input
my $text = "The quick brown fox jumps over the lazy dog. The dog was really lazy and the fox was quite quick.";

# Create a hash to store word counts
my %word_count;

# Split the text into words and count them
my @words = split(/\s+/, $text);
foreach my $word (@words) {
    # Remove punctuation and convert to lowercase for consistent counting
    $word =~ s/[^\w]//g;
    $word = lc($word);
    
    # Skip empty strings
    next if $word eq '';
    
    # Increment count for this word
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Results saved to: $filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counting completed. Results saved to $filename\n";

# Print the results to the console as well
print "\nWord counts:\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}