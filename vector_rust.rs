// Código Rust para crear un vector, añadir elementos, mostrarlos y guardarlos en un archivo con nombre aleatorio
// Para compilar: rustc vector_rust.rs -o vector_app
// Para ejecutar: ./vector_app

use std::fs::File;
use std::io::{self, Write};
use std::time::{SystemTime, UNIX_EPOCH};

fn generate_random_filename() -> String {
    // Generar un número aleatorio basado en el tiempo actual en milisegundos
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("El tiempo fue antes de la época de Unix");
    let random_number = since_the_epoch.as_millis() as u32;
    format!("vector_{}.txt", random_number)
}

fn main() -> io::Result<()> {
    // ============================================
    // CREAR UN VECTOR Y AÑADIR ELEMENTOS
    // ============================================
    let mut numeros: Vec<i32> = Vec::new();
    
    // Añadir elementos al vector
    numeros.push(10);
    numeros.push(25);
    numeros.push(37);
    numeros.push(42);
    numeros.push(58);
    
    // ============================================
    // MOSTRAR LOS ELEMENTOS DEL VECTOR
    // ============================================
    println!("=== Elementos del vector ===");
    
    // Método 1: Usando iteración con enumerate
    for (indice, valor) in numeros.iter().enumerate() {
        println!("Índice {}: {}", indice, valor);
    }
    
    // Método 2: Mostrar el vector completo
    println!("\nVector completo: {:?}", numeros);
    
    // Método 3: Acceder por índice
    println!("\nPrimer elemento: {}", numeros[0]);
    println!("Último elemento: {}", numeros[numeros.len() - 1]);
    
    // ============================================
    // GENERAR NOMBRE DE ARCHIVO ALEATORIO
    // ============================================
    let nombre_archivo = generate_random_filename();
    println!("\nGuardando en archivo: {}", nombre_archivo);
    
    // ============================================
    // GUARDAR EL VECTOR EN UN ARCHIVO
    // ============================================
    let mut archivo = File::create(&nombre_archivo)?;
    
    // Escribir cada elemento del vector en el archivo
    for numero in &numeros {
        writeln!(archivo, "{}", numero)?;
    }
    
    println!("¡Elementos guardados exitosamente!");
    println!("Archivo creado: {}", nombre_archivo);
    
    Ok(())
}
