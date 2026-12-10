// swift-tools-version: 5.9
// Host target Other Linker Flags: $(inherited) -ObjC
import PackageDescription

let package = Package(
    name: "UBiddingAdOctAdapter",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "UBiddingAdOctAdapter",
            targets: [
                "UBiddingAdOctAdapterLink",
                "UBiddingAdOctAdapter",
            ]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/ubixai/UBiddingAdSDK.git",
            from: "4.2.0"
        ),
        .package(
            url: "https://gitee.com/zy_octopus/octopus_ios_sdk",
            revision: "b710b5423a592fd400cb6715f0157a12ce97e05f"
        ),
    ],
    targets: [
        .target(
            name: "UBiddingAdOctAdapterLink",
            dependencies: [
                .product(
                    name: "UBiddingAdSDK",
                    package: "UBiddingAdSDK"
                ),
                .product(
                    name: "OctopusSDK",
                    package: "octopus_ios_sdk"
                ),
                "UBiddingAdOctAdapter",
            ],
            path: "SPM/UBiddingAdOctAdapterLink",
            publicHeadersPath: "include"
        ),
        .binaryTarget(
            name: "UBiddingAdOctAdapter",
            path: "UBiddingAdOctAdapter.xcframework"
        ),
    ]
)
