# Crea un array en Crystal, ordénalo y guárdalo en un archivo con nombre aleatorio
# El nombre del archivo será pasado como argumento

# Crear un array con elementos desordenados
array = [5, 2, 8, 1, 9]

# Ordenar el array
sorted_array = array.sort

# Obtener el nombre del archivo desde los argumentos
filename = ARGV[0]?

# Si no se proporciona nombre de archivo, usar uno por defecto
filename = "output.txt" if filename.nil?

# Guardar el array ordenado en el archivo
File.write(filename, sorted_array.join(" "))

puts "Array ordenado guardado en: #{filename}"