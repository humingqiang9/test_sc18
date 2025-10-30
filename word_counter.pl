#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text to count words from
my $text = "Este é um exemplo de texto para contar palavras. 
As palavras serão contadas usando um hash em Perl. 
Este texto contém várias palavras repetidas e únicas.
O script irá contar cada palavra e salvar os resultados.";

# Create a hash to store word counts
my %word_count;

# Convert text to lowercase and split into words
my @words = split(/\s+/, lc($text));

foreach my $word (@words) {
    # Remove punctuation
    $word =~ s/[^\w]//g;
    
    # Skip empty strings
    next if $word eq '';
    
    # Increment count for this word
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);

print $fh "Contagem de palavras:\n";
print $fh "-" x 30 . "\n";

# Sort the hash by word for consistent output
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Contagem de palavras salva no arquivo: $filename\n";