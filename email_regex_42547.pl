#!/usr/bin/perl
use strict;
use warnings;

my $text = 'Contact John at john.doe@gmail.com or admin@example.org for assistance. Also info@test.co.uk';
my @emails = $text =~ /\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/g;
print "Found emails: " . join(", ", @emails) . "\n";
