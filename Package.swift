// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorWebviewVersionChecker",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorWebviewVersionChecker",
            targets: ["WebviewVersionCheckerPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "WebviewVersionCheckerPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/WebviewVersionCheckerPlugin"),
        .testTarget(
            name: "WebviewVersionCheckerPluginTests",
            dependencies: ["WebviewVersionCheckerPlugin"],
            path: "ios/Tests/WebviewVersionCheckerPluginTests")
    ]
)
