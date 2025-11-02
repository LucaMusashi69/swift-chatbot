# 🍎 Swift Chatbot - Apple Foundation Model Simulator

Un chatbot conversacional implementado en Swift que simula el comportamiento de los **Apple Foundation Models**, completamente multiplataforma y ejecutable en Windows.

## 🎯 Objetivo

Este proyecto demuestra cómo implementar un sistema de IA conversacional en Swift que replica las capacidades principales de los Apple Foundation Models mencionados en el "Machine Learning in Swift Tech Talk", incluyendo:

- 🧠 **Comprensión de lenguaje natural (NLU)**
- 💭 **Memoria conversacional contextual**
- 🗣️ **Generación de texto coherente (NLG)**
- 🔄 **Gestión de contexto multi-turno**
- 🖥️ **Interfaz de consola interactiva**

## 🏗️ Arquitectura

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   User Input    │───▶│  ChatbotEngine   │───▶│  OpenAI Client  │
│   (Console)     │    │  (Orchestrator)  │    │  (LLM Proxy)    │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                                 │
                        ┌──────────────────┐
                        │ ConversationCtx  │
                        │ (Memory System)  │
                        └──────────────────┘
```

## 📋 Requisitos Previos

### Windows
1. **Swift para Windows** (5.9 o superior)
   - Descarga desde: https://swift.org/download/
   - O instala usando Scoop: `scoop install swift`

2. **Visual Studio Build Tools** (requerido para Swift en Windows)
   - Descarga desde: https://visualstudio.microsoft.com/downloads/

3. **Git** (para clonar dependencias)
   - Descarga desde: https://git-scm.com/download/win

4. **Clave de API de OpenAI**
   - Obtén una en: https://platform.openai.com/api-keys

### Verificar Instalación
```powershell
# Verificar Swift
swift --version

# Verificar Git
git --version
```

## 🚀 Instalación y Compilación

### 1. Clonar o Descargar el Proyecto
```powershell
# Si tienes el proyecto en un repositorio
git clone <URL_DEL_REPOSITORIO>
cd swift-chatbot

# O simplemente navega al directorio del proyecto
cd "c:\Users\Angel\Documents\trae_projects\swift chat"
```

### 2. Configurar la Clave de API

**Opción A: Variable de Entorno (Recomendado)**
```powershell
# PowerShell
$env:OPENAI_API_KEY = "tu-clave-de-api-aqui"

# O permanentemente
[Environment]::SetEnvironmentVariable("OPENAI_API_KEY", "tu-clave-de-api-aqui", "User")
```

**Opción B: Archivo .env**
```bash
# Crear archivo .env en el directorio raíz
echo "OPENAI_API_KEY=tu-clave-de-api-aqui" > .env
```

### 3. Compilar el Proyecto
```powershell
# Descargar dependencias y compilar
swift build

# Para compilación optimizada (release)
swift build -c release
```

### 4. Ejecutar el Chatbot
```powershell
# Ejecutar en modo debug
swift run

# Ejecutar con clave de API como argumento
swift run SwiftChatbot --api-key "tu-clave-de-api-aqui"

# Ejecutar la versión compilada directamente
.\.build\debug\SwiftChatbot.exe

# Versión release (más rápida)
.\.build\release\SwiftChatbot.exe
```

## 🎮 Uso del Chatbot

### Comandos Básicos
Una vez iniciado el chatbot, puedes usar estos comandos:

- `help` o `ayuda` - Mostrar ayuda
- `stats` o `estadisticas` - Ver estadísticas de la sesión
- `context` o `contexto` - Ver estado del contexto conversacional
- `clear` o `limpiar` - Reiniciar el contexto
- `exit` o `salir` - Cerrar el chatbot

### Opciones de Línea de Comandos
```powershell
# Mostrar ayuda
swift run SwiftChatbot --help

# Usar modelo específico
swift run SwiftChatbot --model gpt-4

# Modo verbose (debug)
swift run SwiftChatbot --verbose

# Test de conectividad
swift run SwiftChatbot --test-only
```

### Ejemplo de Sesión
```
🤖 Asistente: ¡Hola! Soy un simulador del Apple Foundation Model. ¿En qué puedo ayudarte?

💬 Tú: Explícame qué es la inteligencia artificial

🤖 Asistente: La inteligencia artificial (IA) es una rama de la informática que se enfoca en crear sistemas capaces de realizar tareas que normalmente requieren inteligencia humana...

💬 Tú: ¿Cómo funciona el machine learning?

🤖 Asistente: El machine learning es un subcampo de la IA que permite a las máquinas aprender y mejorar automáticamente a partir de la experiencia...

💬 Tú: stats

📊 ESTADÍSTICAS DE LA SESIÓN
⏰ Duración de la sesión: 2.3 minutos
💬 Total de interacciones: 2
📝 Tokens procesados: 245
⚡ Tiempo promedio de respuesta: 1.45s
🧠 Contexto actual: 2/3 interacciones

💬 Tú: exit
👋 ¡Gracias por usar el Apple Foundation Model Simulator!
```

## 🔧 Estructura del Proyecto

```
swift-chatbot/
├── Package.swift                    # Configuración del proyecto Swift
├── README.md                        # Este archivo
├── FoundationModelSimulation.md     # Documentación técnica detallada
├── Sources/
│   └── SwiftChatbot/
│       ├── main.swift              # Punto de entrada del programa
│       ├── ChatbotEngine.swift     # Motor principal del chatbot
│       ├── ConversationContext.swift # Sistema de memoria contextual
│       └── OpenAIClient.swift      # Cliente HTTP para API de OpenAI
└── Tests/
    └── SwiftChatbotTests/
        └── SwiftChatbotTests.swift # Tests unitarios
```

## 🧠 Componentes del Foundation Model

### 1. Natural Language Understanding (NLU)
- **Archivo:** `ChatbotEngine.swift`
- **Función:** Análisis y comprensión del input del usuario
- **Simula:** Procesamiento sintáctico y semántico del texto

### 2. Context Management
- **Archivo:** `ConversationContext.swift`
- **Función:** Mantiene memoria de las últimas 3 interacciones
- **Simula:** Sistema de memoria a corto plazo del Foundation Model

### 3. Natural Language Generation (NLG)
- **Archivo:** `OpenAIClient.swift`
- **Función:** Generación de respuestas contextuales
- **Simula:** Proceso de inferencia y generación del modelo

### 4. Response Formatting
- **Archivo:** `ChatbotEngine.swift`
- **Función:** Presentación estructurada de respuestas
- **Simula:** Sistema de output del Foundation Model

## 🐛 Solución de Problemas

### Error: "No se pudo conectar con el modelo"
- ✅ Verifica tu clave de API de OpenAI
- ✅ Comprueba tu conexión a internet
- ✅ Asegúrate de tener créditos en tu cuenta de OpenAI

### Error de Compilación en Windows
```powershell
# Limpiar y recompilar
swift package clean
swift build
```

### Error: "Command not found"
- ✅ Verifica que Swift esté instalado correctamente
- ✅ Reinicia PowerShell después de instalar Swift
- ✅ Verifica que Swift esté en tu PATH

### Problemas de Dependencias
```powershell
# Actualizar dependencias
swift package update

# Resolver dependencias
swift package resolve
```

## 🧪 Ejecutar Tests

```powershell
# Ejecutar todos los tests
swift test

# Ejecutar tests con verbose
swift test --verbose
```

## 📊 Características Técnicas

- **Lenguaje:** Swift 5.9+
- **Plataformas:** Windows, macOS, Linux
- **Dependencias:**
  - AsyncHTTPClient (comunicación HTTP)
  - ArgumentParser (CLI)
- **API:** OpenAI GPT-3.5-turbo/GPT-4
- **Memoria:** Contexto de 3 interacciones
- **Interfaz:** Línea de comandos interactiva

## 🔮 Extensiones Futuras

- [ ] Soporte para modelos locales (Ollama, etc.)
- [ ] Interfaz gráfica con SwiftUI
- [ ] Soporte multimodal (imágenes, audio)
- [ ] Persistencia de conversaciones
- [ ] Múltiples perfiles de usuario
- [ ] Integración con Core ML

## 📚 Recursos Adicionales

- [Documentación Técnica Detallada](FoundationModelSimulation.md)
- [Swift.org - Documentación Oficial](https://swift.org/documentation/)
- [OpenAI API Documentation](https://platform.openai.com/docs)
- [Machine Learning in Swift Tech Talk](https://developer.apple.com/videos/)

## 📄 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

---

**¿Necesitas ayuda?** Abre un issue o consulta la [documentación técnica detallada](FoundationModelSimulation.md) para más información sobre la implementación.