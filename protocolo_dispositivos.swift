// Protocolo para dispositivos conectables en Swift

import Foundation

/// Protocolo que define la interfaz básica para dispositivos conectables
protocol Conectable {
    /// Identificador único del dispositivo
    var id: String { get set }
    
    /// Nombre del dispositivo
    var nombre: String { get set }
    
    /// Estado de conexión (conectado/desconectado)
    var estaConectado: Bool { get set }
    
    /// Dirección IP del dispositivo
    var direccionIP: String? { get set }
}

extension Conectable {
    /// Método para conectar el dispositivo
    func conectar() {
        guard !estaConectado else {
            print("⚠️  El dispositivo '\(nombre)' ya está conectado.")
            return
        }
        
        if let ip = direccionIP {
            print("🔌 Conectando a \(nombre) en \(ip)...")
            estaConectado = true
            print("✅ Dispositivo '\(nombre)' conectado exitosamente.")
        } else {
            print("❌ No se puede conectar: dirección IP no definida.")
        }
    }
    
    /// Método para desconectar el dispositivo
    func desconectar() {
        guard estaConectado else {
            print("⚠️  El dispositivo '\(nombre)' ya está desconectado.")
            return
        }
        
        print("🔌 Desconectando \(nombre)...")
        estaConectado = false
        print("✅ Dispositivo '\(nombre)' desconectado.")
    }
    
    /// Método para mostrar información del dispositivo
    func mostrarInfo() {
        print("\n📱 Información del Dispositivo:")
        print("   ID: \(id)")
        print("   Nombre: \(nombre)")
        print("   Estado: \(estaConectado ? "Conectado" : "Desconectado")")
        if let ip = direccionIP {
            print("   IP: \(ip)")
        }
        print("")
    }
}

// MARK: - Implementaciones concretas

struct SmartTV: Conectable {
    var id: String
    var nombre: String
    var estaConectado: Bool = false
    var direccionIP: String?
    var resolucion: String
    
    init(id: String, nombre: String, resolucion: String) {
        self.id = id
        self.nombre = nombre
        self.resolucion = resolucion
    }
}

struct ThermostatoInteligente: Conectable {
    var id: String
    var nombre: String
    var estaConectado: Bool = false
    var direccionIP: String?
    var temperaturaActual: Double
    var temperaturaDeseada: Double
    
    init(id: String, nombre: String, tempActual: Double, tempDeseada: Double) {
        self.id = id
        self.nombre = nombre
        self.temperaturaActual = tempActual
        self.temperaturaDeseada = tempDeseada
    }
}

struct SensorMovimiento: Conectable {
    var id: String
    var nombre: String
    var estaConectado: Bool = false
    var direccionIP: String?
    var ultimaDeteccion: Date?
    
    init(id: String, nombre: String) {
        self.id = id
        self.nombre = nombre
    }
}

// MARK: - Ejemplo de uso

print("=== Protocolo para Dispositivos Conectables ===\n")

// Crear dispositivos
let tv = SmartTV(id: "TV001", nombre: "Samsung QLED 55\"", resolucion: "4K")
tv.direccionIP = "192.168.1.100"

let termostato = ThermostatoInteligente(id: "THERM001", nombre: "Nest Learning", tempActual: 22.5, tempDeseada: 24.0)
termostato.direccionIP = "192.168.1.101"

let sensor = SensorMovimiento(id: "SENSOR001", nombre: "Aqara Motion Sensor")
sensor.direccionIP = "192.168.1.102"

// Mostrar información inicial
tv.mostrarInfo()
termostato.mostrarInfo()
sensor.mostrarInfo()

// Probar operaciones de conexión
tv.conectar()
tv.mostrarInfo()

termostato.conectar()
termostato.mostrarInfo()

// Intentar conectar dos veces
tv.conectar()

// Desconectar dispositivos
tv.desconectar()
termostato.desconectar()

// Dispositivo sin IP
let sensorSinIP = SensorMovimiento(id: "SENSOR002", nombre: "Sensor Sin IP")
sensorSinIP.mostrarInfo()
sensorSinIP.conectar()