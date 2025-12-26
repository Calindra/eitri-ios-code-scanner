// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "EitriCodeScanner",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        // O produto final inclui tanto o binário quanto as dependências transitivas
        .library(
            name: "EitriCodeScanner",
            targets: ["EitriCodeScanner", "EitriCodeScannerDependencies"]),
    ],
    dependencies: [
        .package(url: "https://github.com/twostraws/CodeScanner.git", exact: "2.5.1")
    ],
    targets: [
        // Target "ponte" para garantir que as dependências externas sejam baixadas e linkadas
        .target(
            name: "EitriCodeScannerDependencies",
            dependencies: [
                .product(name: "CodeScanner", package: "CodeScanner"),
            ]
        ),
        // O framework binário compilado
        .binaryTarget(
            name: "EitriCodeScanner",
            path: "EitriCodeScanner.xcframework"
        )
    ]
)