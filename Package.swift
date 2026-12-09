// swift-tools-version:6.2

import PackageDescription

let package = Package(
	name: "swiftui-introspect",
	platforms: [
		.iOS(.v13),
		.macCatalyst(.v13),
		.macOS(.v12),
		.tvOS(.v13),
		.visionOS(.v1),
	],
	products: [
		.library(name: "SwiftUIIntrospect", targets: ["SwiftUIIntrospect"]),
	],
	traits: [
		.trait(name: "OpenSwiftUI", description: "Build introspection for OpenSwiftUI views."),
	],
	dependencies: [
		.package(url: "https://github.com/OpenSwiftUIProject/OpenSwiftUI-spm.git", from: "0.26.0"),
	],
	targets: [
		.target(
			name: "SwiftUIIntrospect",
			dependencies: [
				.product(name: "OpenSwiftUI", package: "OpenSwiftUI-spm", condition: .when(traits: ["OpenSwiftUI"])),
			],
			path: "Sources",
		),
	],
)

for target in package.targets {
	target.swiftSettings = target.swiftSettings ?? []
	target.swiftSettings? += [
		.enableUpcomingFeature("ExistentialAny"),
		.enableUpcomingFeature("ImmutableWeakCaptures"),
		.enableUpcomingFeature("InferIsolatedConformances"),
		.enableUpcomingFeature("InternalImportsByDefault"),
		.enableUpcomingFeature("MemberImportVisibility"),
		.enableUpcomingFeature("NonisolatedNonsendingByDefault"),
	]
}
