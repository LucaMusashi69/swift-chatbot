import Foundation

/// ChatbotEngine - Motor principal que simula el comportamiento del Apple Foundation Model
///
/// Esta clase actúa como el núcleo del chatbot, orquestando la interacción entre:
/// - La entrada del usuario (comprensión del lenguaje natural)
/// - El contexto conversacional (memoria a corto plazo)
/// - El modelo de generación de lenguaje (simulado via OpenAI)
/// - La salida formateada (presentación de respuestas)
///
/// Simula los componentes principales del Apple Foundation Model:
/// 1. Natural Language Understanding (NLU) - Comprensión del input
/// 2. Context Management - Gestión del contexto conversacional
/// 3. Natural Language Generation (NLG) - Generación de respuestas
/// 4. Response Formatting - Formateo y presentación
class ChatbotEngine {
    
    /// Cliente para comunicación con el modelo de lenguaje
    private let openAIClient: OpenAIClient
    
    /// Contexto conversacional para mantener coherencia
    private let conversationContext: ConversationContext
    
    /// Estado del motor del chatbot
    private var isRunning: Bool = false
    
    /// Estadísticas de la sesión
    private var sessionStats: SessionStats
    
    /// Estructura para mantener estadísticas de la sesión
    struct SessionStats {
        var totalInteractions: Int = 0
        var totalTokensProcessed: Int = 0
        var sessionStartTime: Date = Date()
        var averageResponseTime: Double = 0.0
        private var responseTimes: [Double] = []
        
        mutating func addResponseTime(_ time: Double) {
            responseTimes.append(time)
            averageResponseTime = responseTimes.reduce(0, +) / Double(responseTimes.count)
        }
        
        var sessionDuration: TimeInterval {
            return Date().timeIntervalSince(sessionStartTime)
        }
    }
    
    /// Inicializador del motor del chatbot
    /// - Parameter apiKey: Clave de API para el servicio de lenguaje
    init(apiKey: String) {
        self.openAIClient = OpenAIClient(apiKey: apiKey)
        self.conversationContext = ConversationContext()
        self.sessionStats = SessionStats()
        
        print("🚀 [ChatbotEngine] Inicializando motor del Apple Foundation Model Simulator")
        print("🧠 [Memory] Sistema de contexto activado")
        print("🔗 [API] Cliente de modelo de lenguaje configurado")
    }
    
    /// Inicia el bucle principal del chatbot
    /// Esta función simula el ciclo de vida completo del Foundation Model
    func startChatLoop() async {
        isRunning = true
        sessionStats.sessionStartTime = Date()
        
        await displayWelcomeMessage()
        
        // Verificar conectividad antes de iniciar
        print("🔍 [System] Verificando conectividad con el modelo...")
        let isConnected = await openAIClient.testConnection()
        
        if !isConnected {
            print("❌ [Error] No se pudo conectar con el modelo de lenguaje")
            print("💡 [Tip] Verifica tu clave de API y conexión a internet")
            return
        }
        
        print("✅ [System] Conexión establecida. ¡Listo para conversar!")
        print("\n" + "="*60)
        
        // Bucle principal de conversación
        while isRunning {
            await processUserInteraction()
        }
        
        await shutdown()
    }
    
    /// Procesa una interacción completa del usuario
    /// Simula el pipeline completo del Foundation Model:
    /// Input → Understanding → Context → Generation → Output
    private func processUserInteraction() async {
        // 1. FASE DE INPUT - Captura de entrada del usuario
        print("\n💬 Tú: ", terminator: "")
        guard let userInput = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines),
              !userInput.isEmpty else {
            print("⚠️  [Input] Entrada vacía. Intenta de nuevo.")
            return
        }
        
        let startTime = Date()
        
        // 2. FASE DE COMPRENSIÓN - Análisis del comando
        if await handleSpecialCommands(userInput) {
            return
        }
        
        // 3. FASE DE CONTEXTO - Preparación del contexto conversacional
        print("🧠 [NLU] Procesando entrada del usuario...")
        let contextualPrompt = conversationContext.getFormattedContext()
        
        do {
            // 4. FASE DE GENERACIÓN - Llamada al modelo de lenguaje
            print("🤖 [NLG] Generando respuesta...")
            let response = try await openAIClient.generateResponse(
                userMessage: userInput,
                context: contextualPrompt
            )
            
            // 5. FASE DE OUTPUT - Presentación de la respuesta
            await displayAssistantResponse(response)
            
            // 6. FASE DE MEMORIA - Actualización del contexto
            conversationContext.addInteraction(
                userMessage: userInput,
                assistantResponse: response
            )
            
            // Actualizar estadísticas
            let responseTime = Date().timeIntervalSince(startTime)
            sessionStats.totalInteractions += 1
            sessionStats.addResponseTime(responseTime)
            sessionStats.totalTokensProcessed += userInput.count + response.count
            
            print("⏱️  [Performance] Tiempo de respuesta: \(String(format: "%.2f", responseTime))s")
            
        } catch {
            await handleError(error)
        }
    }
    
    /// Maneja comandos especiales del sistema
    /// - Parameter input: Entrada del usuario
    /// - Returns: true si se procesó un comando especial
    private func handleSpecialCommands(_ input: String) async -> Bool {
        let command = input.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        switch command {
        case "exit", "quit", "salir":
            print("👋 [System] Cerrando chatbot...")
            isRunning = false
            return true
            
        case "help", "ayuda":
            await displayHelpMessage()
            return true
            
        case "stats", "estadisticas":
            displaySessionStats()
            return true
            
        case "context", "contexto":
            displayContextInfo()
            return true
            
        case "clear", "limpiar":
            conversationContext.clearContext()
            print("🧹 [Memory] Contexto limpiado. Conversación reiniciada.")
            return true
            
        default:
            return false
        }
    }
    
    /// Muestra el mensaje de bienvenida
    private func displayWelcomeMessage() async {
        let welcomeMessage = """
        
        ╔══════════════════════════════════════════════════════════════╗
        ║                🍎 Apple Foundation Model Simulator            ║
        ║                     Swift Chatbot v1.0                      ║
        ╚══════════════════════════════════════════════════════════════╝
        
        🤖 Este chatbot simula el comportamiento de los Apple Foundation Models
        🧠 Características implementadas:
           • Comprensión de lenguaje natural (NLU)
           • Generación de texto contextual (NLG)
           • Memoria conversacional (últimas 3 interacciones)
           • Procesamiento multiplataforma (Windows compatible)
        
        💡 Comandos disponibles:
           • 'help' - Mostrar ayuda
           • 'stats' - Ver estadísticas de la sesión
           • 'context' - Ver estado del contexto
           • 'clear' - Limpiar contexto
           • 'exit' - Salir del chatbot
        
        """
        print(welcomeMessage)
    }
    
    /// Muestra la respuesta del asistente con formato
    /// - Parameter response: Respuesta generada por el modelo
    private func displayAssistantResponse(_ response: String) async {
        print("\n🤖 Asistente: \(response)")
    }
    
    /// Muestra el mensaje de ayuda
    private func displayHelpMessage() async {
        let helpMessage = """
        
        📚 AYUDA - Apple Foundation Model Simulator
        
        🎯 Propósito:
        Este chatbot demuestra cómo implementar un sistema de IA conversacional
        en Swift que simula el comportamiento de los Apple Foundation Models.
        
        🔧 Comandos disponibles:
        • help/ayuda     - Mostrar esta ayuda
        • stats          - Ver estadísticas de la sesión actual
        • context        - Ver información del contexto conversacional
        • clear/limpiar  - Reiniciar el contexto de la conversación
        • exit/salir     - Cerrar el chatbot
        
        💬 Uso normal:
        Simplemente escribe tu mensaje y presiona Enter. El chatbot mantendrá
        el contexto de las últimas 3 interacciones para respuestas coherentes.
        
        """
        print(helpMessage)
    }
    
    /// Muestra las estadísticas de la sesión actual
    private func displaySessionStats() {
        let stats = """
        
        📊 ESTADÍSTICAS DE LA SESIÓN
        
        ⏰ Duración de la sesión: \(String(format: "%.1f", sessionStats.sessionDuration / 60)) minutos
        💬 Total de interacciones: \(sessionStats.totalInteractions)
        📝 Tokens procesados: \(sessionStats.totalTokensProcessed)
        ⚡ Tiempo promedio de respuesta: \(String(format: "%.2f", sessionStats.averageResponseTime))s
        🧠 Contexto actual: \(conversationContext.interactionCount)/3 interacciones
        
        """
        print(stats)
    }
    
    /// Muestra información del contexto actual
    private func displayContextInfo() {
        print("\n" + conversationContext.getContextSummary())
        
        if conversationContext.hasContext {
            print("\n📝 Vista previa del contexto:")
            let preview = conversationContext.getFormattedContext()
            let lines = preview.components(separatedBy: "\n").prefix(10)
            for line in lines {
                print("   \(line)")
            }
            if preview.components(separatedBy: "\n").count > 10 {
                print("   ... (contexto truncado)")
            }
        }
    }
    
    /// Maneja errores durante la generación de respuestas
    /// - Parameter error: Error ocurrido
    private func handleError(_ error: Error) async {
        print("❌ [Error] Ocurrió un problema al generar la respuesta:")
        print("   \(error.localizedDescription)")
        
        if error is OpenAIError {
            print("💡 [Tip] Verifica tu clave de API y conexión a internet")
        }
        
        print("🔄 [System] Puedes intentar de nuevo o escribir 'help' para más opciones")
    }
    
    /// Cierra el motor del chatbot y libera recursos
    private func shutdown() async {
        print("\n🔌 [System] Cerrando conexiones...")
        
        do {
            try await openAIClient.shutdown()
        } catch {
            print("⚠️  [Warning] Error al cerrar cliente: \(error)")
        }
        
        displaySessionStats()
        
        print("""
        
        👋 ¡Gracias por usar el Apple Foundation Model Simulator!
        
        📈 Resumen de la sesión:
        • Se procesaron \(sessionStats.totalInteractions) interacciones
        • Duración total: \(String(format: "%.1f", sessionStats.sessionDuration / 60)) minutos
        
        🍎 Este proyecto demuestra cómo Swift puede utilizarse para crear
           sistemas de IA conversacional multiplataforma, simulando las
           capacidades de los Apple Foundation Models.
        
        """)
    }
}