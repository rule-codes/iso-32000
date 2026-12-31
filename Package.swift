// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iso-32000",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ISO 32000", targets: ["ISO 32000"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iso-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "ISO 32000",
            dependencies: [
                .product(name: "ISO", package: "iso-publications")
            ]
        ),
        .testTarget(
            name: "ISO 32000 Tests",
            dependencies: [.target(name: "ISO 32000")]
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
