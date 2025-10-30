#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an array with some initial values
my @array = (10, 20, 30, 40, 50);

print "Original array: @array\n";

# Manipulate the array: reverse, add elements, sort
@array = reverse @array;
print "After reverse: @array\n";

push @array, 60, 70;
print "After adding 60 and 70: @array\n";

@array = sort { $a <=> $b } @array;
print "After sorting numerically: @array\n";

# Generate a random filename
my $random_filename = "array_output_" . int(rand(10000)) . ".txt";

# Write the final array to the file
open(my $fh, '>', $random_filename) or die "Cannot open file '$random_filename': $!";
print $fh "Final array: @array\n";
close($fh);

print "Array saved to file: $random_filename\n";