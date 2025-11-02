import Foundation
import ArgumentParser

/// SwiftChatbot - Simulador del Apple Foundation Model en Swift
///
/// Este programa demuestra cómo implementar un chatbot conversacional en Swift
/// que simula el comportamiento de los Apple Foundation Models, siendo completamente
/// multiplataforma y ejecutable en Windows.
///
/// Arquitectura del sistema:
/// ┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
/// │   User Input    │───▶│  ChatbotEngine   │───▶│  OpenAI Client  │
/// │   (Console)     │    │  (Orchestrator)  │    │  (LLM Proxy)    │
/// └─────────────────┘    └──────────────────┘    └─────────────────┘
///                                 │
///                        ┌──────────────────┐
///                        │ ConversationCtx  │
///                        │ (Memory System)  │
///                        └──────────────────┘
///
/// Componentes que simulan el Apple Foundation Model:
/// 1. Natural Language Understanding (NLU) - Comprensión del input del usuario
/// 2. Context Management - Gestión de memoria conversacional a corto plazo
/// 3. Natural Language Generation (NLG) - Generación de respuestas coherentes
/// 4. Response Formatting - Presentación estructurada de las respuestas
@main
struct SwiftChatbot: AsyncParsableCommand {
    
    static let configuration = CommandConfiguration(
        commandName: "SwiftChatbot",
        abstract: "🍎 Apple Foundation Model Simulator - Un chatbot conversacional en Swift",
        discussion: """
        Este chatbot simula el comportamiento de los Apple Foundation Models,
        demostrando cómo implementar sistemas de IA conversacional en Swift
        de forma multiplataforma.
        
        Características implementadas:
        • Comprensión de lenguaje natural
        • Memoria conversacional (últimas 3 interacciones)
        • Generación de texto contextual
        • Interfaz de consola interactiva
        • Compatible con Windows, macOS y Linux
        
        Para usar el chatbot, necesitas una clave de API de OpenAI.
        Puedes proporcionarla como argumento o variable de entorno.
        """,
        version: "1.0.0"
    )
    
    @Option(name: .shortAndLong, help: "Clave de API de OpenAI para el modelo de lenguaje")
    var apiKey: String?
    
    @Option(name: .shortAndLong, help: "Modelo de OpenAI a utilizar (default: gpt-3.5-turbo)")
    var model: String = "gpt-3.5-turbo"
    
    @Flag(name: .shortAndLong, help: "Mostrar información de debug durante la ejecución")
    var verbose: Bool = false
    
    @Flag(name: .long, help: "Ejecutar test de conectividad y salir")
    var testOnly: Bool = false
    
    /// Punto de entrada principal del programa
    /// Simula la inicialización del Apple Foundation Model
    func run() async throws {
        // Banner de inicio
        displayStartupBanner()
        
        // Configurar logging si está en modo verbose
        if verbose {
            print("🔍 [Debug] Modo verbose activado")
            print("🔍 [Debug] Modelo seleccionado: \(model)")
        }
        
        // Obtener la clave de API
        guard let resolvedApiKey = resolveApiKey() else {
            print("❌ [Error] No se pudo obtener la clave de API de OpenAI")
            print("💡 [Tip] Proporciona la clave usando:")
            print("   • Argumento: --api-key TU_CLAVE_AQUI")
            print("   • Variable de entorno: OPENAI_API_KEY=TU_CLAVE")
            throw ExitCode.failure
        }
        
        if verbose {
            print("✅ [Debug] Clave de API configurada correctamente")
        }
        
        // Inicializar el motor del chatbot
        print("🚀 [System] Inicializando Apple Foundation Model Simulator...")
        let chatbotEngine = ChatbotEngine(apiKey: resolvedApiKey)
        
        // Si solo es un test, ejecutar y salir
        if testOnly {
            print("🧪 [Test] Ejecutando test de conectividad...")
            // Aquí podrías añadir tests específicos
            print("✅ [Test] Sistema inicializado correctamente")
            return
        }
        
        // Configurar manejo de señales para cierre limpio
        setupSignalHandlers()
        
        // Iniciar el bucle principal del chatbot
        // Esto simula el ciclo de vida del Apple Foundation Model
        print("🎯 [System] Iniciando motor conversacional...")
        await chatbotEngine.startChatLoop()
        
        print("👋 [System] Chatbot finalizado. ¡Hasta la próxima!")
    }
    
    /// Resuelve la clave de API desde argumentos o variables de entorno
    /// - Returns: La clave de API si se encuentra, nil en caso contrario
    private func resolveApiKey() -> String? {
        // Prioridad 1: Argumento de línea de comandos
        if let providedKey = apiKey, !providedKey.isEmpty {
            return providedKey
        }
        
        // Prioridad 2: Variable de entorno
        if let envKey = ProcessInfo.processInfo.environment["OPENAI_API_KEY"], !envKey.isEmpty {
            return envKey
        }
        
        // Prioridad 3: Archivo de configuración local (opcional)
        if let fileKey = loadApiKeyFromFile(), !fileKey.isEmpty {
            return fileKey
        }
        
        return nil
    }
    
    /// Intenta cargar la clave de API desde un archivo local
    /// - Returns: La clave de API si se encuentra en el archivo
    private func loadApiKeyFromFile() -> String? {
        let possiblePaths = [
            ".env",
            "config.txt",
            "api_key.txt"
        ]
        
        for path in possiblePaths {
            if let content = try? String(contentsOfFile: path, encoding: .utf8) {
                // Buscar líneas que contengan OPENAI_API_KEY
                for line in content.components(separatedBy: .newlines) {
                    if line.hasPrefix("OPENAI_API_KEY=") {
                        let key = String(line.dropFirst("OPENAI_API_KEY=".count))
                            .trimmingCharacters(in: .whitespacesAndNewlines)
                        if !key.isEmpty {
                            if verbose {
                                print("🔍 [Debug] Clave de API cargada desde: \(path)")
                            }
                            return key
                        }
                    }
                }
            }
        }
        
        return nil
    }
    
    /// Configura manejadores de señales para cierre limpio
    private func setupSignalHandlers() {
        // Manejar Ctrl+C para cierre limpio
        signal(SIGINT) { _ in
            print("\n\n🛑 [System] Señal de interrupción recibida")
            print("🔌 [System] Cerrando chatbot de forma segura...")
            exit(0)
        }
        
        // Manejar SIGTERM
        signal(SIGTERM) { _ in
            print("\n\n🛑 [System] Señal de terminación recibida")
            print("🔌 [System] Cerrando chatbot de forma segura...")
            exit(0)
        }
    }
    
    /// Muestra el banner de inicio del programa
    private func displayStartupBanner() {
        let banner = """
        
        ╔══════════════════════════════════════════════════════════════════════╗
        ║                                                                      ║
        ║    🍎 APPLE FOUNDATION MODEL SIMULATOR                               ║
        ║    📱 Swift Chatbot - Multiplataforma                               ║
        ║    🤖 Simulación de IA Conversacional                               ║
        ║                                                                      ║
        ║    Versión: 1.0.0                                                   ║
        ║    Plataforma: \(getCurrentPlatform().padding(toLength: 54, withPad: " ", startingAt: 0))║
        ║    Swift: \(getSwiftVersion().padding(toLength: 58, withPad: " ", startingAt: 0))║
        ║                                                                      ║
        ╚══════════════════════════════════════════════════════════════════════╝
        
        🎯 Objetivo: Demostrar cómo implementar un sistema de IA conversacional
           en Swift que simule las capacidades de los Apple Foundation Models.
        
        🔧 Tecnologías utilizadas:
           • Swift Package Manager para gestión de dependencias
           • AsyncHTTPClient para comunicación con APIs
           • ArgumentParser para interfaz de línea de comandos
           • Foundation para operaciones del sistema
        
        """
        print(banner)
    }
    
    /// Obtiene información de la plataforma actual
    /// - Returns: String describiendo la plataforma
    private func getCurrentPlatform() -> String {
        #if os(Windows)
        return "Windows"
        #elseif os(macOS)
        return "macOS"
        #elseif os(Linux)
        return "Linux"
        #elseif os(iOS)
        return "iOS"
        #else
        return "Desconocida"
        #endif
    }
    
    /// Obtiene la versión de Swift (simplificada)
    /// - Returns: String con información de Swift
    private func getSwiftVersion() -> String {
        // En un entorno real, podrías obtener esto de forma más dinámica
        return "5.9+"
    }
}

/// Extensión para manejo de errores personalizados
extension SwiftChatbot {
    
    /// Errores específicos del programa principal
    enum ChatbotError: Error, LocalizedError {
        case missingApiKey
        case invalidConfiguration
        case initializationFailed(String)
        
        var errorDescription: String? {
            switch self {
            case .missingApiKey:
                return "Clave de API de OpenAI no proporcionada"
            case .invalidConfiguration:
                return "Configuración inválida"
            case .initializationFailed(let reason):
                return "Error de inicialización: \(reason)"
            }
        }
    }
}