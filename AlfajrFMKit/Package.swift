// swift-tools-version: 6.2
import PackageDescription

// Everything in the app that is not a view. The package never imports SwiftUI, UIKit or AppKit.
let package = Package(
	name: "AlfajrFMKit",
	platforms: [.iOS(.v26), .macOS(.v26)], // the app's, IPHONEOS_DEPLOYMENT_TARGET and MACOSX_DEPLOYMENT_TARGET in the Xcode project
	products: [
		.library(name: "AlfajrFMKit", targets: ["AlfajrFMKit"]),
	],
	targets: [
		// One module: Domain/ and the folders that come later (API/, Store/) are folders of it, not targets
		.target(
			name: "AlfajrFMKit",
			path: "Sources"
		),
		.testTarget(
			name: "AlfajrFMKitTests",
			dependencies: ["AlfajrFMKit"],
			path: "Tests/AlfajrFMKitTests"
		),
	],
	swiftLanguageModes: [.v6] // the app's, SWIFT_VERSION in the Xcode project
)
