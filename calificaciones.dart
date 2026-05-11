import 'dart:io';
import 'dart:math';

void main() async {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 9.5,
    'Historia': 8.0,
    'Ciencias': 9.0,
    'Literatura': 7.5,
    'Inglés': 8.5,
  };

  // Generar un nombre de archivo aleatorio
  Random random = Random();
  String nombreAleatorio = 'calificaciones_${random.nextInt(10000)}.txt';

  // Convertir el Map a formato JSON string
  String contenido = calificaciones.entries
      .map((e) => '${e.key}: ${e.value}')
      .join('\n');

  // Guardar el contenido en el archivo
  try {
    File archivo = File(nombreAleatorio);
    await archivo.writeAsString(contenido);
    print('Calificaciones guardadas exitosamente en: $nombreAleatorio');
    print('\nContenido del archivo:');
    print(contenido);
  } catch (e) {
    print('Error al guardar el archivo: $e');
  }
}
