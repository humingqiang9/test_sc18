import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var deviceName: String { get }
    
    /// ID único del dispositivo
    var deviceId: String { get }
    
    /// Método para conectar al dispositivo
    func connect() async throws
    
    /// Método para desconectar del dispositivo
    func disconnect()
    
    /// Método para verificar si el dispositivo está disponible
    func isAvailable() async throws -> Bool
}

/// Extensión con implementación por defecto opcional
extension ConnectableDevice {
    func isAvailable() async throws -> Bool {
        return isConnected
    }
}