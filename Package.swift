// swift-tools-version: 6.0
// The KeyVoice marketing + legal website, built with Ignite (twostraws).

import PackageDescription

let package = Package(
    name: "KeyVoiceWeb",
    platforms: [.macOS(.v13)],
    dependencies: [
        .package(url: "https://github.com/twostraws/Ignite.git", from: "0.6.9")
    ],
    targets: [
        .executableTarget(
            name: "KeyVoiceWeb",
            dependencies: ["Ignite"]
        )
    ]
)
