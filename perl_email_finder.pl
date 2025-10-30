#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = q{Please contact us at support@example.com or sales@company.org for more information.};

# Find all email addresses using regex
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)+/g;

# Print found emails
print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}