#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach john.doe\@test-domain.co.uk or admin\@my-site.com";

# Regular expression to find email addresses
my @emails = $text =~ /[\w\.\-]+\@[\w\-]+(?:\.[\w\-]+)+/g;

print "Found emails: @emails\n";

# If you want to search in a file or user input, you can use this instead:
# while (<STDIN>) {
#     my @line_emails = $_ =~ /[\w\.\-]+\@[\w\-]+(\.[\w\-]+)+/g;
#     print "Found emails: @line_emails\n" if @line_emails;
# }