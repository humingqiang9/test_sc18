#!/usr/bin/perl
# Error statistics from log file: /workspace/sample.log
# Generated on: Tue Oct 28 12:52:18 2025

my %error_stats = (
    'critical' => 2,
    'error' => 11,
    'exception' => 3,
    'fatal' => 2,
    'warning' => 4,
);

# Print error statistics
print "Error Statistics from /workspace/sample.log:\n";
for my $error (sort keys %error_stats) {
    print "$error: $error_stats{$error}\n";
}
