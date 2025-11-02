import Foundation
import AsyncHTTPClient
import NIOCore
import NIOHTTP1

/// OpenAIClient - Simula la interfaz de comunicación con Apple Foundation Models
///
/// Esta clase actúa como un proxy que simula cómo una aplicación se comunicaría
/// con los Apple Foundation Models. En lugar de usar los modelos locales de Apple,
/// utiliza la API de OpenAI para demostrar el patrón de comunicación.
///
/// Aspectos que simula del Foundation Model:
/// - Procesamiento de lenguaje natural
/// - Generación de texto contextual
/// - Manejo de conversaciones multi-turno
/// - Respuestas coherentes basadas en contexto
class OpenAIClient {
    
    /// Estructuras para el manejo de la API de OpenAI
    struct ChatCompletionRequest: Codable {
        let model: String
        let messages: [Message]
        let maxTokens: Int
        let temperature: Double
        
        enum CodingKeys: String, CodingKey {
            case model
            case messages
            case maxTokens = "max_tokens"
            case temperature
        }
    }
    
    struct Message: Codable {
        let role: String
        let content: String
    }
    
    struct ChatCompletionResponse: Codable {
        let choices: [Choice]
        
        struct Choice: Codable {
            let message: Message
        }
    }
    
    /// Cliente HTTP para realizar las peticiones
    private let httpClient: HTTPClient
    
    /// API Key de OpenAI (en producción debería venir de variables de entorno)
    private let apiKey: String
    
    /// URL base de la API de OpenAI
    private let baseURL = "https://api.openai.com/v1"
    
    /// Modelo a utilizar (simula diferentes variantes del Foundation Model)
    private let model: String
    
    /// Inicializador del cliente
    /// - Parameters:
    ///   - apiKey: Clave de API de OpenAI
    ///   - model: Modelo a utilizar (por defecto gpt-3.5-turbo)
    init(apiKey: String, model: String = "gpt-3.5-turbo") {
        self.httpClient = HTTPClient(eventLoopGroupProvider: .createNew)
        self.apiKey = apiKey
        self.model = model
        
        print("🤖 [Foundation Model] Inicializando simulación del Apple Foundation Model")
        print("📡 [API] Conectando con modelo: \(model)")
    }
    
    /// Genera una respuesta basada en el contexto y mensaje del usuario
    /// - Parameters:
    ///   - userMessage: Mensaje del usuario
    ///   - context: Contexto de la conversación
    /// - Returns: Respuesta generada por el modelo
    ///
    /// Esta función simula el proceso de inferencia del Apple Foundation Model:
    /// 1. Procesamiento del contexto conversacional
    /// 2. Comprensión del lenguaje natural del usuario
    /// 3. Generación de respuesta coherente y contextual
    func generateResponse(userMessage: String, context: String) async throws -> String {
        print("🧠 [Foundation Model] Procesando entrada del usuario...")
        print("📝 [NLP] Analizando: '\(userMessage.prefix(50))...'")
        
        // Preparar los mensajes para la API
        // Esto simula cómo el Foundation Model estructura el contexto
        var messages: [Message] = []
        
        // Mensaje del sistema con contexto (simula la configuración del modelo)
        messages.append(Message(role: "system", content: context))
        
        // Mensaje del usuario actual
        messages.append(Message(role: "user", content: userMessage))
        
        // Crear la petición
        let request = ChatCompletionRequest(
            model: model,
            messages: messages,
            maxTokens: 150,  // Limita la respuesta (simula limitaciones del modelo)
            temperature: 0.7  // Controla la creatividad (simula parámetros del Foundation Model)
        )
        
        // Codificar la petición a JSON
        let requestData = try JSONEncoder().encode(request)
        
        // Crear la petición HTTP
        var httpRequest = HTTPClientRequest(url: "\(baseURL)/chat/completions")
        httpRequest.method = .POST
        httpRequest.headers.add(name: "Authorization", value: "Bearer \(apiKey)")
        httpRequest.headers.add(name: "Content-Type", value: "application/json")
        httpRequest.body = .bytes(requestData)
        
        print("🌐 [API] Enviando petición al modelo...")
        
        // Realizar la petición
        let response = try await httpClient.execute(httpRequest, timeout: .seconds(30))
        
        // Verificar el código de estado
        guard response.status == .ok else {
            let errorBody = try await response.body.collect(upTo: 1024 * 1024)
            let errorString = String(buffer: errorBody)
            print("❌ [API Error] Código: \(response.status), Respuesta: \(errorString)")
            throw OpenAIError.apiError("Error de API: \(response.status)")
        }
        
        // Leer y decodificar la respuesta
        let responseBody = try await response.body.collect(upTo: 1024 * 1024)
        let responseData = Data(buffer: responseBody)
        
        let completionResponse = try JSONDecoder().decode(ChatCompletionResponse.self, from: responseData)
        
        guard let choice = completionResponse.choices.first else {
            throw OpenAIError.noResponse("No se recibió respuesta del modelo")
        }
        
        let generatedResponse = choice.message.content.trimmingCharacters(in: .whitespacesAndNewlines)
        
        print("✅ [Foundation Model] Respuesta generada exitosamente")
        print("📤 [Output] Longitud: \(generatedResponse.count) caracteres")
        
        return generatedResponse
    }
    
    /// Cierra el cliente HTTP
    /// Importante para liberar recursos en aplicaciones de consola
    func shutdown() async throws {
        print("🔌 [Foundation Model] Cerrando conexión...")
        try await httpClient.shutdown()
    }
    
    /// Verifica la conectividad con la API
    /// - Returns: true si la conexión es exitosa
    func testConnection() async -> Bool {
        do {
            let testMessage = "Hola, ¿puedes responder con 'OK'?"
            let testContext = "Responde únicamente con 'OK' para confirmar la conexión."
            let response = try await generateResponse(userMessage: testMessage, context: testContext)
            
            print("🔍 [Test] Respuesta de prueba: \(response)")
            return response.lowercased().contains("ok")
        } catch {
            print("❌ [Test] Error en prueba de conexión: \(error)")
            return false
        }
    }
}

/// Errores específicos del cliente OpenAI
enum OpenAIError: Error, LocalizedError {
    case apiError(String)
    case noResponse(String)
    case invalidAPIKey
    case networkError(String)
    
    var errorDescription: String? {
        switch self {
        case .apiError(let message):
            return "Error de API: \(message)"
        case .noResponse(let message):
            return "Sin respuesta: \(message)"
        case .invalidAPIKey:
            return "Clave de API inválida"
        case .networkError(let message):
            return "Error de red: \(message)"
        }
    }
}