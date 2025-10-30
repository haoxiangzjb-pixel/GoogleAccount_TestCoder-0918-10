import Foundation

/// Protocolo que define las capacidades básicas de un dispositivo conectable
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// ID único del dispositivo
    var identifier: String { get }
    
    /// Intenta conectar al dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: `true` si el dispositivo está disponible, `false` en caso contrario
    func isAvailable() -> Bool
}

/// Extensión con implementación por defecto opcional
extension ConnectableDevice {
    func isAvailable() -> Bool {
        return isConnected
    }
}