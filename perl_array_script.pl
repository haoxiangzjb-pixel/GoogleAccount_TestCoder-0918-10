#!/usr/bin/perl
use strict;
use warnings;

# Crear un array inicial
my @array = (1, 2, 3, 4, 5);

print "Array original: @array\n";

# Manipular el array
push @array, 6;           # Añadir elemento al final
unshift @array, 0;        # Añadir elemento al principio
my $eliminado = pop @array;  # Eliminar último elemento
splice(@array, 2, 1);     # Eliminar elemento en posición 2

print "Array manipulado: @array\n";
print "Elemento eliminado: $eliminado\n";

# Generar nombre de archivo aleatorio
my $nombre_archivo = "archivo_" . int(rand(10000)) . ".txt";

# Guardar el array en el archivo
open(my $fh, '>', $nombre_archivo) or die "No se pudo abrir el archivo: $!";
foreach my $elemento (@array) {
    print $fh "$elemento\n";
}
close($fh);

print "Array guardado en: $nombre_archivo\n";
