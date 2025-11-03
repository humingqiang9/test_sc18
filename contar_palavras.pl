#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e únicas. Vamos contar cada palavra no texto.";

# Criar um hash para armazenar a contagem de palavras
my %contagem_palavras;

# Remover pontuação e converter para minúsculas
$texto =~ s/[^\w\s]/ /g;
$texto = lc($texto);

# Separar o texto em palavras e contar
my @palavras = split(/\s+/, $texto);
foreach my $palavra (@palavras) {
    # Remover espaços vazios
    $palavra =~ s/^\s+|\s+$//g;
    next if $palavra eq '';
    $contagem_palavras{$palavra}++;
}

# Criar um arquivo temporário com nome aleatório
my ($fh, $nome_arquivo) = tempfile(SUFFIX => '.txt', UNLINK => 0);
print "Arquivo de saída: $nome_arquivo\n";

# Escrever a contagem de palavras no arquivo
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras concluída e salva no arquivo.\n";