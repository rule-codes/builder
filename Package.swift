// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "builder",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Builder",
            targets: ["Builder"]
        ),
        .library(
            name: "Builder Test Support",
            targets: ["Builder Test Support"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/buffer", branch: "main", traits: ["Linear"]),
        .package(
            url: "https://github.com/rule-codes/initialization",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["MemorySmall", "MemoryAllocatorArena", "MemoryInline"]),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
    ],
    targets: [
        .target(
            name: "Builder",
            dependencies: [
                .product(name: "Buffer Linear", package: "buffer"),
                .product(name: "Initialization", package: "initialization"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Storage", package: "storage"),
                .product(name: "Memory Small", package: "memory"),
            ]
        ),
        .target(
            name: "Builder Test Support",
            dependencies: [
                .target(name: "Builder"),
                .product(name: "Initialization Test Support", package: "initialization"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Builder Tests",
            dependencies: [
                .target(name: "Builder Test Support"),
                .target(name: "Builder"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Buffer Linear", package: "buffer"),
                .product(name: "Memory Small", package: "memory"),
                .product(name: "Storage", package: "storage"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
