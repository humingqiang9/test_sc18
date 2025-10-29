#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR/) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

my ($error_count, $error_lines) = count_errors($log_file);

print "Log file: $log_file\n";
print "Total errors found: $error_count\n";
print "\nError details:\n";
foreach my $error_line (@$error_lines) {
    print "  $error_line\n";
}

# Save results to a randomly named file
my $random_name = "log_stats_" . int(rand(10000)) . ".pl";
open(my $out_fh, '>', $random_name) or die "Cannot create output file '$random_name': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated log statistics\n";
print $out_fh "# Log file: $log_file\n";
print $out_fh "# Total errors: $error_count\n";
print $out_fh "\n\$error_count = $error_count;\n";
print $out_fh "\@error_lines = (\n";
foreach my $error_line (@$error_lines) {
    print $out_fh "    \"" . $error_line . "\",\n";
}
print $out_fh ");\n";

close($out_fh);

print "\nResults saved to: $random_name\n";