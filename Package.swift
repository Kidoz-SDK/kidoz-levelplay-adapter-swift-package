// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "KidozIronSourceAdapter",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "KidozIronSourceAdapter",
            targets: ["KidozIronSourceAdapterTarget"]
        )
    ],
    dependencies: [
            .package(url: "https://github.com/Kidoz-SDK/kidoz-sdk-swift-package.git", from: "11.0.0"),
            .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", from: "9.0.0")
        ],
    targets: [
        
        .target(
            name: "KidozIronSourceAdapterTarget",
            dependencies: [
                .product(name: "KidozSDK", package: "kidoz-sdk-swift-package"),
                .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
                "KidozIronSourceAdapter"
            ]
        ),
        .binaryTarget(
            name: "KidozIronSourceAdapter",
            url: "https://github.com/Kidoz-SDK/kidoz-ios-frameworks/raw/refs/heads/main/mediation/ironSource/3.0.0/KidozIronSourceAdapter.zip",
            checksum: "35dec38e51a8a3a3c0db6b3c5c6cf296c0f183b6c63fe82d2eb62de79565b1a8"
        )
    ]
)
