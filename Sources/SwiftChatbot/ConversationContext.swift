import Foundation

/// ConversationContext - Simula la memoria contextual del Apple Foundation Model
/// 
/// Esta clase implementa un sistema de contexto conversacional que mantiene
/// las últimas interacciones para proporcionar coherencia en la conversación,
/// similar a como funcionan los Apple Foundation Models para mantener el contexto
/// de la conversación y generar respuestas más coherentes.
///
/// Características que simula del Foundation Model:
/// - Memoria a corto plazo: Mantiene las últimas 3 interacciones
/// - Contexto semántico: Preserva el hilo de la conversación
/// - Gestión de memoria: Limita el contexto para evitar sobrecarga
class ConversationContext {
    
    /// Estructura que representa una interacción en la conversación
    struct Interaction {
        let userMessage: String
        let assistantResponse: String
        let timestamp: Date
        
        init(userMessage: String, assistantResponse: String) {
            self.userMessage = userMessage
            self.assistantResponse = assistantResponse
            self.timestamp = Date()
        }
    }
    
    /// Array que mantiene las últimas interacciones (máximo 3)
    /// Simula la ventana de contexto limitada de los Foundation Models
    private var interactions: [Interaction] = []
    
    /// Límite máximo de interacciones a mantener en memoria
    /// Este valor simula las limitaciones de contexto de los modelos reales
    private let maxInteractions = 3
    
    /// Añade una nueva interacción al contexto
    /// - Parameters:
    ///   - userMessage: El mensaje del usuario
    ///   - assistantResponse: La respuesta del asistente
    ///
    /// Esta función simula cómo el Foundation Model actualiza su contexto
    /// con nueva información, manteniendo solo las interacciones más recientes
    func addInteraction(userMessage: String, assistantResponse: String) {
        let interaction = Interaction(userMessage: userMessage, assistantResponse: assistantResponse)
        interactions.append(interaction)
        
        // Mantener solo las últimas 3 interacciones (ventana deslizante)
        // Esto simula la gestión de memoria del Foundation Model
        if interactions.count > maxInteractions {
            interactions.removeFirst()
        }
        
        print("🧠 [Context] Contexto actualizado. Interacciones en memoria: \(interactions.count)")
    }
    
    /// Genera el contexto formateado para enviar a la API
    /// - Returns: String con el contexto de la conversación
    ///
    /// Esta función simula cómo el Foundation Model estructura el contexto
    /// para mantener la coherencia conversacional
    func getFormattedContext() -> String {
        guard !interactions.isEmpty else {
            return "Eres un asistente útil y amigable."
        }
        
        var context = "Eres un asistente útil y amigable. Aquí está el contexto de nuestra conversación reciente:\n\n"
        
        for (index, interaction) in interactions.enumerated() {
            context += "Interacción \(index + 1):\n"
            context += "Usuario: \(interaction.userMessage)\n"
            context += "Asistente: \(interaction.assistantResponse)\n\n"
        }
        
        context += "Continúa la conversación de manera coherente basándote en este contexto."
        
        return context
    }
    
    /// Obtiene un resumen del estado actual del contexto
    /// - Returns: String con información sobre el contexto actual
    ///
    /// Función de utilidad para debugging y monitoreo del contexto
    func getContextSummary() -> String {
        return """
        📊 Estado del Contexto:
        - Interacciones almacenadas: \(interactions.count)/\(maxInteractions)
        - Última actualización: \(interactions.last?.timestamp.formatted() ?? "N/A")
        - Memoria utilizada: \(Double(interactions.count) / Double(maxInteractions) * 100, specifier: "%.1f")%
        """
    }
    
    /// Limpia todo el contexto de la conversación
    /// Útil para reiniciar la conversación desde cero
    func clearContext() {
        interactions.removeAll()
        print("🧹 [Context] Contexto limpiado. Iniciando conversación fresca.")
    }
    
    /// Verifica si hay contexto disponible
    /// - Returns: true si hay al menos una interacción almacenada
    var hasContext: Bool {
        return !interactions.isEmpty
    }
    
    /// Obtiene el número de interacciones actuales
    var interactionCount: Int {
        return interactions.count
    }
}