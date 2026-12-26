import Testing
@testable import AlfajrFMKit

@Suite struct NetworkKindTests {
	@Test(arguments: [
		(false, true, NetworkKind.none),
		(true, true, .cellular),
		(true, false, .other),
	])
	func mapsThePath(satisfied: Bool, cellular: Bool, expected: NetworkKind) {
		#expect(NetworkKind(satisfied: satisfied, cellular: cellular) == expected)
	}
}
