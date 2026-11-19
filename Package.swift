// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "Astrolabe",
    platforms: [
      .iOS(.v15), .tvOS(.v15)
    ],
    products: [
      .library(name: "Astrolabe", targets: ["Astrolabe"])
    ],
    dependencies: [
      .package(url: "https://github.com/ReactiveX/RxSwift.git", .upToNextMajor(from: "6.9.0")),
      .package(url: "https://github.com/Quick/Nimble.git", from: "13.0.0"),
      .package(url: "https://github.com/Quick/Quick.git", from: "7.0.0")
    ],
    targets: [
      .target(
        name: "Astrolabe",
        dependencies: [
          .product(name: "RxSwift", package: "RxSwift"),
          .product(name: "RxCocoa", package: "RxSwift")
        ],
        path: "./Sources",
        linkerSettings: [
          .linkedFramework("UIKit", .when(platforms: [.iOS, .tvOS])),
        ]
      ),
      .testTarget(
        name: "AstrolabeTests",
        dependencies: [
          "Astrolabe",
          .product(name: "Nimble", package: "Nimble"),
          .product(name: "Quick", package: "Quick")
        ]
      )
    ],
    swiftLanguageVersions: [.v5]
)
