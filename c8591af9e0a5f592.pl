#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = q{Please contact us at support@example.com or sales@company.org for more information.};

# Find all email addresses using regex (non-capturing groups)
my @emails = $text =~ /\b[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)+\b/g;

# Print found emails
print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}