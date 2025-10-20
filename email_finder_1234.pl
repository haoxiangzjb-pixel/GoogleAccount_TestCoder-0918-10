#!/usr/bin/perl
use strict;
use warnings;

my $text = 'Please contact us at support@example.com or sales@company.org for more information. You can also reach admin@test-site.net';
my @emails = $text =~ /\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/g;
print "Found emails: " . join(", ", @emails) . "\n";