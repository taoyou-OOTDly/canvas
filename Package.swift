// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "CanvasEditor",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .iOSApplication(
            name: "CanvasEditor",
            targets: ["CanvasEditor"],
            bundleIdentifier: "com.example.CanvasEditor",
            teamIdentifier: "TEAMID",
            displayVersion: "1.0",
            bundleVersion: "1",
            accentColor: .presetColor(.orange),
            supportedDeviceFamilies: [
                .phone,
                .pad
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeLeft,
                .landscapeRight
            ],
            infoPlist: .extendingDefault(with: [
                "UILaunchScreen": [:]
            ])
        )
    ],
    dependencies: [],
    targets: [
        .executableTarget(
            name: "CanvasEditor",
            path: "Sources/CanvasEditor"
        )
    ],
    swiftLanguageVersions: [
        .v5
    ]
)
