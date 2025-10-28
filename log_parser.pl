#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $random_string = "";
    my @chars = ("a".."z", "A".."Z", "0".."9");
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open log file for reading
open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";

# Hash to store error counts
my %error_counts = ();

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    
    # Look for error patterns (case insensitive)
    if ($line =~ /error|exception|fatal|critical|warning|critical/i) {
        my $error_type = $&;  # The matched string
        $error_counts{lc($error_type)}++;
    }
    
    # Also look for specific error keywords
    if ($line =~ /ERROR/i) {
        $error_counts{'error'}++;
    }
    if ($line =~ /EXCEPTION/i) {
        $error_counts{'exception'}++;
    }
    if ($line =~ /FATAL/i) {
        $error_counts{'fatal'}++;
    }
    if ($line =~ /CRITICAL/i) {
        $error_counts{'critical'}++;
    }
    if ($line =~ /WARNING/i) {
        $error_counts{'warning'}++;
    }
}

close($fh);

# Generate a random filename
my $output_file = generate_random_filename();

# Write results to the random-named .pl file
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Error statistics from log file: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "my \%error_stats = (\n";

for my $error_type (sort keys %error_counts) {
    print $out_fh "    '$error_type' => $error_counts{$error_type},\n";
}

print $out_fh ");\n\n";
print $out_fh "# Print error statistics\n";
print $out_fh "print \"Error Statistics from $log_file:\\n\";\n";
print $out_fh "for my \$error (sort keys \%error_stats) {\n";
print $out_fh "    print \"\$error: \$error_stats{\$error}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Error statistics have been saved to '$output_file'\n";

# Display the statistics
print "\nError Statistics from $log_file:\n";
for my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}