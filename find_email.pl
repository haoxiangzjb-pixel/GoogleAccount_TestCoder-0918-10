#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using regular expressions

my $text = 'Contact us at support@example.com or sales@company.org for more information. Invalid: @.com and valid.email@domain.co.uk';

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Find all email addresses
my @emails = $text =~ /$email_regex/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}