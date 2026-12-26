import Testing
@testable import AlfajrFMKit

@Suite struct StationLinkTests {
	@Test(arguments: StationLink.allCases)
	func hasAHost(link: StationLink) {
		#expect(link.url.host() != nil)
	}
}
