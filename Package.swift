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
            name: "Builder Standard Library Integration",
            targets: ["Builder Standard Library Integration"]
        ),
        .library(
            name: "Builder Apple Foundation Integration",
            targets: ["Builder Apple Foundation Integration"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/buffer-linear",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/initialization",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/memory-allocation",
            branch: "main",
            traits: ["MemorySmall", "MemoryAllocatorArena", "MemoryInline"]
        ),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
    ],
    targets: [
        .target(
            name: "Builder",
            dependencies: [
                .product(
                    name: "Buffer Linear",
                    package: "buffer-linear"
                ),
                .product(
                    name: "Initialization",
                    package: "initialization"
                ),
                .product(
                    name: "Memory Allocator",
                    package: "memory-allocation"
                ),
                .product(name: "Storage", package: "storage"),
                .product(name: "Memory Small", package: "memory-allocation"),
            ]
        ),
        .target(
            name: "Builder Standard Library Integration",
            dependencies: [.target(name: "Builder")]
        ),
        .target(
            name: "Builder Apple Foundation Integration",
            dependencies: [
                .target(name: "Builder"),
                .target(name: "Builder Standard Library Integration"),
            ]
        ),
        .testTarget(
            name: "Builder Tests",
            dependencies: [
                .target(name: "Builder"),
                .product(name: "Buffer Linear", package: "buffer-linear"),
                .product(name: "Memory Small", package: "memory-allocation"),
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
