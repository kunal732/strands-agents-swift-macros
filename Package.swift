// swift-tools-version: 6.0

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "strands-agents-swift-macros",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
        .tvOS(.v17),
    ],
    products: [
        .library(name: "StrandsAgentsToolMacros", targets: ["StrandsAgentsToolMacros"]),
    ],
    dependencies: [
        .package(url: "https://github.com/kunal732/strands-agents-swift.git", branch: "master"),
        .package(url: "https://github.com/swiftlang/swift-syntax.git", from: "600.0.0"),
    ],
    targets: [
        .target(
            name: "StrandsAgentsToolMacros",
            dependencies: [
                .product(name: "StrandsAgents", package: "strands-agents-swift"),
                "StrandsAgentsMacrosPlugin",
            ],
            path: "Sources/StrandsAgentsToolMacros"
        ),
        .macro(
            name: "StrandsAgentsMacrosPlugin",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ],
            path: "Sources/StrandsAgentsMacros"
        ),
    ]
)
