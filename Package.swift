// swift-tools-version: 5.9
// Package.swift - Configuración del proyecto Swift Chatbot
// Este archivo define las dependencias y estructura del proyecto

import PackageDescription

let package = Package(
    name: "SwiftChatbot",
    platforms: [
        .macOS(.v13),
        .iOS(.v16),
        .watchOS(.v9),
        .tvOS(.v16)
    ],
    products: [
        // Producto ejecutable principal
        .executable(
            name: "SwiftChatbot",
            targets: ["SwiftChatbot"]
        ),
    ],
    dependencies: [
        // Dependencia para manejo de HTTP requests de forma asíncrona
        .package(url: "https://github.com/swift-server/async-http-client.git", from: "1.19.0"),
        // Dependencia para parsing JSON de forma más elegante
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.2.0")
    ],
    targets: [
        // Target principal ejecutable
        .executableTarget(
            name: "SwiftChatbot",
            dependencies: [
                .product(name: "AsyncHTTPClient", package: "async-http-client"),
                .product(name: "ArgumentParser", package: "swift-argument-parser")
            ],
            path: "Sources/SwiftChatbot"
        ),
        // Target de tests
        .testTarget(
            name: "SwiftChatbotTests",
            dependencies: ["SwiftChatbot"]
        ),
    ]
)