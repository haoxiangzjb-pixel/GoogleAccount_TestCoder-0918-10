// Exemplo de uso de match em Rust para tratar diferentes valores de enum
use std::fs::File;
use std::io::Write;

// Definindo um enum para representar diferentes tipos de dados
#[derive(Debug)]
enum TipoDado {
    Texto(String),
    Numero(i32),
    Booleano(bool),
    Nulo,
}

// Função que usa match para tratar diferentes valores do enum
fn processar_tipo(dado: TipoDado) -> String {
    match dado {
        TipoDado::Texto(s) => format!("Recebido texto: '{}'", s),
        TipoDado::Numero(n) => format!("Recebido número: {}", n),
        TipoDado::Booleano(b) => format!("Recebido booleano: {}", b),
        TipoDado::Nulo => "Recebido valor nulo".to_string(),
    }
}

fn main() {
    // Criando alguns valores de exemplo
    let valores = vec![
        TipoDado::Texto("Olá, Rust!".to_string()),
        TipoDado::Numero(42),
        TipoDado::Booleano(true),
        TipoDado::Nulo,
        TipoDado::Texto("Mundo!".to_string()),
        TipoDado::Numero(-7),
        TipoDado::Booleano(false),
    ];

    // Processando cada valor e acumulando resultados
    let resultado = valores
        .into_iter()
        .map(|v| processar_tipo(v))
        .collect::<Vec<String>>()
        .join("\n");

    // Salvando em um arquivo com nome aleatório
    let random_filename = format!("saida_{}.txt", rand::random::<u32>());
    let mut file = File::create(&random_filename).expect("Falha ao criar arquivo");
    file.write_all(resultado.as_bytes()).expect("Falha ao escrever no arquivo");
    
    println!("Resultado salvo em: {}", random_filename);
    println!("\nConteúdo:");
    println!("{}", resultado);
}

// Adicionando a dependência rand ao projeto (necessário adicionar ao Cargo.toml em um projeto real)
// Para este exemplo, usaremos um "mock" simples de geração de número aleatório
mod rand {
    pub fn random<T: Random>() -> T {
        T::random()
    }
    
    pub trait Random {
        fn random() -> Self;
    }
    
    impl Random for u32 {
        fn random() -> Self {
            // Simulando um número aleatório com base no tempo (simplificado)
            use std::time::SystemTime;
            SystemTime::now()
                .duration_since(SystemTime::UNIX_EPOCH)
                .unwrap()
                .as_nanos() as u32
        }
    }
}