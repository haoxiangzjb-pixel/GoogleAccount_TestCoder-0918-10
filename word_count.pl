#!/usr/bin/perl
use strict;
use warnings;

# Texto de exemplo para contagem de palavras
my $texto = "Este é um exemplo de texto. Este texto contém várias palavras. 
Algumas palavras se repetem neste exemplo. Vamos contar todas as palavras.";

# Hash para armazenar a contagem de palavras
my %contagem_palavras;

# Dividir o texto em palavras (removendo pontuação e convertendo para minúsculas)
my @palavras = split(/\s+/, $texto);

foreach my $palavra (@palavras) {
    # Remover pontuação e converter para minúsculas
    $palavra =~ s/[^\w]//g;
    $palavra = lc($palavra);
    
    # Ignorar strings vazias
    next if $palavra eq '';
    
    # Incrementar a contagem no hash
    $contagem_palavras{$palavra}++;
}

# Gerar nome de arquivo aleatório
my $nome_arquivo = "contagem_" . int(rand(10000)) . ".txt";

# Salvar resultados no arquivo
open(my $fh, '>', $nome_arquivo) or die "Não foi possível abrir o arquivo: $!";

print $fh "Contagem de Palavras\n";
print $fh "=" x 30 . "\n\n";

foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Arquivo '$nome_arquivo' criado com sucesso!\n";
print "Total de palavras únicas: " . scalar(keys %contagem_palavras) . "\n";
