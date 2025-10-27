#!/usr/bin/perl
use strict;
use warnings;

# Regular expression for matching email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Sample text to search for emails
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@domain.co.uk for more information.';

print "Searching for emails in the text:\n$text\n\n";

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found " . scalar(@emails) . " email(s):\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# Example of reading from a file if provided as an argument
if (@ARGV) {
    my $filename = $ARGV[0];
    if (-e $filename && -r $filename) {
        open my $fh, '<', $filename or die "Could not open file '$filename': $!";
        my $file_content = do { local $/; <$fh> };
        close $fh;
        
        my @file_emails = $file_content =~ /($email_regex)/g;
        
        if (@file_emails) {
            print "\nFound in file '$filename':\n";
            foreach my $email (@file_emails) {
                print "- $email\n";
            }
        } else {
            print "\nNo emails found in file '$filename'.\n";
        }
    } else {
        print "\nFile '$filename' does not exist or is not readable.\n";
    }
}