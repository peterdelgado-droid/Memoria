// swift-tools-version: 6.0
import PackageDescription
let package = Package(name: "MemoriaCore", targets: [
    .target(name: "MemoriaCore", path: "App", exclude: ["Reader.swift", "Canario.png"]),
    .testTarget(name: "ReaderTests", dependencies: ["MemoriaCore"], path: "Tests")
])
