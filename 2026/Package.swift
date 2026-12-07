// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

func day(_ n: Int) -> Target {
    let name = n < 10 ? "Day0\(n)" : "Day\(n)"
    return .executableTarget(name: name, dependencies: ["AoC"])
}

let package = Package(
    name: "2026",
    platforms: [.macOS(.v13)],
    targets: [.target(name: "AoC")] + (1...7).map(day)
)
