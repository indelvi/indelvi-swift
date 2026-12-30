// swift-tools-version: 6.2

import PackageDescription

// Every target uses these.
let settings: [SwiftSetting] = [
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("ImmutableWeakCaptures"),
    .enableUpcomingFeature("InferIsolatedConformances"),
    .enableUpcomingFeature("InternalImportsByDefault"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .strictMemorySafety(),
    // SwiftPM ignores this where another package depends on this one.
    .treatAllWarnings(as: .error),
]

let package = Package(
    name: "indelvi-swift",
    platforms: [.iOS(.v26), .macOS(.v26)],
    products: [
        .library(name: "IndelviElements", targets: ["IndelviElements"]),
        .library(name: "IndelviObservations", targets: ["IndelviObservations"]),
        .library(name: "IndelviSpeech", targets: ["IndelviSpeech"]),
    ],
    targets: [
        .target(name: "IndelviElements", swiftSettings: settings),
        .target(
            name: "IndelviObservations",
            dependencies: ["IndelviElements", "IndelviSpeech"],
            swiftSettings: settings
        ),
        .target(name: "IndelviSpeech", swiftSettings: settings),
        .target(name: "SharedCases", path: "Tests/SharedCases", swiftSettings: settings),
        .testTarget(
            name: "IndelviElementsTests",
            dependencies: ["IndelviElements", "SharedCases"],
            swiftSettings: settings
        ),
        .testTarget(
            name: "IndelviObservationsTests",
            dependencies: ["IndelviElements", "IndelviObservations", "IndelviSpeech", "SharedCases"],
            swiftSettings: settings
        ),
        .testTarget(
            name: "IndelviSpeechTests",
            dependencies: ["IndelviSpeech", "SharedCases"],
            swiftSettings: settings
        ),
    ],
    swiftLanguageModes: [.v6]
)
