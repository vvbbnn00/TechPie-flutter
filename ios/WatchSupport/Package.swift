// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "WatchSupport",
  platforms: [.macOS(.v13), .iOS(.v13), .watchOS(.v10)],
  products: [.library(name: "WatchSupport", targets: ["WatchSupport"])],
  dependencies: [
    .package(url: "https://github.com/vvbbnn00/techpie-native-plugin-release.git",
      revision: "822bc94c0e6cadc914046fd3fe9a9cb57f17ccff"),
  ],
  targets: [
    .target(name: "CWatchCrypto", exclude: ["gmssl/LICENSE"],
      cSettings: [.headerSearchPath("gmssl/include"), .headerSearchPath("qrcodegen"), .unsafeFlags(["-UDEBUG", "-DDEBUG=0"])],
      linkerSettings: [.linkedFramework("Security")]),
    .target(name: "WatchSupport", dependencies: [
      "CWatchCrypto",
      .product(name: "TechPieNativePlugin", package: "techpie-native-plugin-release",
        condition: .when(platforms: [.watchOS, .macOS])),
    ]),
    .testTarget(name: "WatchSupportTests", dependencies: ["WatchSupport"], resources: [.copy("Fixtures")]),
  ]
)
