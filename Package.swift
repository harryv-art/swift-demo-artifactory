// swift-tools-version:5.6
// ============================================================
// Swift Package wrapper for lame.xcframework hosted on
// JFrog Artifactory. This is a ready-to-use test Package.swift
// created from sbooth/lame-binary-xcframework (MIT licence).
//
// After running download_and_upload.sh:
//   1. Push this folder to a Git repo
//   2. Tag it: git tag 0.1.2 && git push origin main --tags
//   3. In Xcode: Project > Package Dependencies > Add > <git url>
//      and choose tag 0.1.2
//
// If your Artifactory repository requires authentication,
// consumers must add credentials to ~/.netrc:
//   machine mill.jfrog.info
//   login <username>
//   password <api-key-or-identity-token>
// ============================================================
import PackageDescription

let package = Package(
    name: "lame-binary",
    platforms: [
        .macOS(.v11),
        .iOS(.v15),
        .tvOS(.v15),
    ],
    products: [
        .library(
            name: "lame",
            targets: ["lame"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "lame",
            url: "https://mill.jfrog.info:12102/artifactory/test-swift/QA/lame/lame-0.1.2.XCFramework.zip",
            checksum: "53111002eb05438c02cb4fe4ed9e3a4ce6e4e3932bbb09502f6b3629d0708cc7"
        )
    ]
)
