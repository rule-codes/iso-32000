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
        .library(name: "ISO 32000", targets: ["ISO 32000"]),
        .library(name: "ISO 32000 Flate", targets: ["ISO 32000 Flate"]),
        .library(
            name: "ISO 32000 3 Terms and definitions",
            targets: ["ISO 32000 3 Terms and definitions"]
        ),
        .library(name: "ISO 32000 7 Syntax", targets: ["ISO 32000 7 Syntax"]),
        .library(name: "ISO 32000 8 Graphics", targets: ["ISO 32000 8 Graphics"]),
        .library(name: "ISO 32000 9 Text", targets: ["ISO 32000 9 Text"]),
        .library(
            name: "ISO 32000 12 Interactive features",
            targets: ["ISO 32000 12 Interactive features"]
        ),
        .library(
            name: "ISO 32000 14 Document interchange",
            targets: ["ISO 32000 14 Document interchange"]
        ),
        .library(name: "ISO 32000 Annex D", targets: ["ISO 32000 Annex D"]),
    ],
    traits: [
        .trait(
            name: "Flate",
            description: "ISO 32000 Flate: FlateDecode stream compression and PNG images, from ietf-rfc-1950 and w3c-png."
        )
    ],
    dependencies: [

        .package(url: "https://github.com/rule-codes/iso", branch: "main"),

        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/geometry",
            branch: "main",
            traits: ["Affine"]
        ),
        .package(
            url: "https://github.com/rule-codes/formatter",
            branch: "main",
            traits: ["Conversions"]
        ),
        .package(
            url: "https://github.com/rule-codes/space",
            branch: "main",
            traits: ["Quantizer", "Scale"]
        ),
        .package(
            url: "https://github.com/rule-codes/quantizer",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/binary",
            branch: "main",
            traits: ["Serializer"]
        ),
        .package(
            url: "https://github.com/rule-codes/byte",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership",
            branch: "main"
        ),

        .package(url: "https://github.com/rule-codes/iso-9899", branch: "main"),
        .package(url: "https://github.com/rule-codes/ieee-754", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/ietf-rfc-1950", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec-61966", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-png", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-14496-22", branch: "main"),
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
        .package(url: "https://github.com/rule-codes/linear", branch: "main"),
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/trigonometry", branch: "main"),
        .package(url: "https://github.com/rule-codes/interval", branch: "main"),
        .package(url: "https://github.com/rule-codes/numeric", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
    ],
    targets: [

        .target(
            name: "ISO 32000 3 Terms and definitions",
            dependencies: [
                .target(name: "ISO 32000"),
                .product(name: "Space", package: "space"),
                .product(name: "ISO", package: "iso"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "Quantizer", package: "quantizer"),
                .product(name: "Linear", package: "linear"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .target(
            name: "ISO 32000 7 Syntax",
            dependencies: [
                .product(name: "ISO", package: "iso"),
                .target(name: "ISO 32000"),
                .product(name: "ISO 9899", package: "iso-9899"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Ordinal", package: "ordinal"),
                .target(name: "ISO 32000 3 Terms and definitions"),
                .target(name: "ISO 32000 Annex D"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "Binary", package: "binary"),
                .product(name: "IEEE 754", package: "ieee-754"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
            ]
        ),
        .target(
            name: "ISO 32000 8 Graphics",
            dependencies: [
                .product(name: "ISO", package: "iso"),
                .target(name: "ISO 32000"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Quantizer", package: "quantizer"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Cardinal", package: "cardinal"),
                .target(name: "ISO 32000 3 Terms and definitions"),
                .target(name: "ISO 32000 7 Syntax"),
                .product(
                    name: "Binary",
                    package: "binary"
                ),
                .product(name: "IEC", package: "iec"),
                .product(name: "IEC 61966", package: "iec-61966"),
                .product(name: "IEC 61966 2-1", package: "iec-61966"),
                .product(name: "Space", package: "space"),
                .product(name: "Linear", package: "linear"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "Angle", package: "angle"),
                .product(name: "Trigonometry", package: "trigonometry"),
                .product(name: "Tagged", package: "tagged"), .product(name: "Interval", package: "interval"),
                .product(name: "Numeric", package: "numeric"),
            ]
        ),
        .target(
            name: "ISO 32000 9 Text",
            dependencies: [
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "ISO", package: "iso"),
                .target(name: "ISO 32000"),
                .product(name: "ISO 9899", package: "iso-9899"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "IEC", package: "iec"),
                .product(name: "IEC 61966", package: "iec-61966"),
                .product(name: "IEC 61966 2-1", package: "iec-61966"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "Space", package: "space"),
                .product(name: "Cardinal", package: "cardinal"),
                .target(name: "ISO 32000 3 Terms and definitions"),
                .target(name: "ISO 32000 7 Syntax"),
                .target(name: "ISO 32000 8 Graphics"),
                .target(name: "ISO 32000 Annex D"),
                .product(name: "ISO 14496-22", package: "iso-14496-22"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .target(
            name: "ISO 32000 12 Interactive features",
            dependencies: [
                .product(name: "ISO", package: "iso"),
                .target(name: "ISO 32000"),
                .target(name: "ISO 32000 9 Text"),
                .target(name: "ISO 32000 Annex D"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "IEC", package: "iec"),
                .product(name: "IEC 61966", package: "iec-61966"),
                .product(name: "IEC 61966 2-1", package: "iec-61966"),
                .product(name: "Ordinal", package: "ordinal"),
                .target(name: "ISO 32000 3 Terms and definitions"),
                .target(name: "ISO 32000 7 Syntax"),
                .target(name: "ISO 32000 8 Graphics"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .target(
            name: "ISO 32000 14 Document interchange",
            dependencies: [
                .target(name: "ISO 32000 3 Terms and definitions"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .target(name: "ISO 32000 7 Syntax"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "Binary", package: "binary"),
            ]
        ),
        .target(
            name: "ISO 32000 Annex D",
            dependencies: [
                .target(name: "ISO 32000 3 Terms and definitions"),
                .product(name: "Byte", package: "byte"),
            ]
        ),

        .target(
            name: "ISO 32000",
            dependencies: [
                .product(name: "ISO", package: "iso")
            ]
        ),
        .target(
            name: "ISO 32000 Flate",
            dependencies: [
                .product(name: "ISO", package: "iso", condition: .when(traits: ["Flate"])),
                .target(name: "ISO 32000"),
                .target(name: "ISO 32000 8 Graphics"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Flate"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Flate"])),
                .target(name: "ISO 32000 12 Interactive features"),
                .target(name: "ISO 32000 3 Terms and definitions"),
                .product(name: "IETF RFC 1950", package: "ietf-rfc-1950", condition: .when(traits: ["Flate"])),
                .product(name: "W3C PNG", package: "w3c-png", condition: .when(traits: ["Flate"])),
            ]
        ),
        .testTarget(
            name: "ISO 32000 Annex D Tests",
            dependencies: [
                .product(name: "ISO", package: "iso"),
                .target(name: "ISO 32000 3 Terms and definitions"),
                .target(name: "ISO 32000 Annex D"),
                .target(name: "ISO 32000"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .testTarget(
            name: "ISO 32000 Tests",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "ISO", package: "iso"),
                .target(name: "ISO 32000 Annex D"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Space", package: "space"),
                .product(name: "Tagged", package: "tagged"),
                .target(name: "ISO 32000 7 Syntax"),
                .target(name: "ISO 32000 14 Document interchange"),
                .target(name: "ISO 32000 8 Graphics"),
                .target(name: "ISO 32000 12 Interactive features"),
                .target(name: "ISO 32000 3 Terms and definitions"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .target(name: "ISO 32000"),
                .target(name: "ISO 32000 9 Text"),
                .target(name: "ISO 32000 Flate"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Binary", package: "binary"),
                .product(name: "IETF RFC 1950", package: "ietf-rfc-1950"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "ISO 14496-22", package: "iso-14496-22"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IEC", package: "iec"),
                .product(name: "IEC 61966", package: "iec-61966"),
                .product(name: "IEC 61966 2-1", package: "iec-61966"),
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
