// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Repro",
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser.git", "1.0.0"..<"2.0.0"),
    ],
    targets: [
        .executableTarget(
            name: "Repro",
            dependencies: [.product(name: "ArgumentParser", package: "swift-argument-parser")]
        ),
    ]
)
