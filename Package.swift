// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "KapitalChat",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "KapitalChat",
            targets: ["KapitalChat"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/onevcat/Kingfisher",
            from: "7.0.0"
        ),
    ],
    targets: [
        // Основной модуль
        .target(
            name: "KapitalChat",
            dependencies: [
                "ExyteMediaPicker",
                "ActivityIndicatorView",
                .product(name: "Kingfisher", package: "Kingfisher"),
            ]
        ),
        
        // ActivityIndicatorView — локальная копия
        .target(
            name: "ActivityIndicatorView",
            path: "Sources/ActivityIndicatorView"
        ),

        // ExyteMediaPicker зависит от AnchoredPopup
        .target(
            name: "ExyteMediaPicker",
            dependencies: [
                "AnchoredPopup"
            ],
            path: "Sources/ExyteMediaPicker"
        ),
        
        // AnchoredPopup — локальная зависимость
        .target(
            name: "AnchoredPopup",
            path: "Sources/AnchoredPopup"
        )
    ]
)
