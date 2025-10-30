use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut vector = Vec::new();
    vector.push(1);
    vector.push(2);
    vector.push(3);
    vector.push(4);
    vector.push(5);

    // Mostrar los elementos del vector
    println!("Elementos del vector: {:?}", vector);

    // Generar un nombre de archivo aleatorio basado en el tiempo
    let tiempo = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Error al obtener el tiempo")
        .as_nanos();
    let nombre_archivo = format!("vector_{}.txt", tiempo);

    // Guardar el vector en el archivo
    let mut archivo = File::create(&nombre_archivo)
        .expect("No se pudo crear el archivo");
    
    writeln!(archivo, "{:?}", vector)
        .expect("No se pudo escribir en el archivo");

    println!("Vector guardado en: {}", nombre_archivo);
}