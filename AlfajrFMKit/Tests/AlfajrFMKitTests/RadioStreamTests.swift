import Testing
@testable import AlfajrFMKit

@Suite struct RadioStreamTests {
	/// Plain HTTP is refused by App Transport Security, and the app has no exception for it
	@Test func everyStreamIsHTTPS() {
		for stream in RadioStream.allCases {
			#expect(stream.url.scheme == "https")
		}
	}

	@Test func theQualitiesAreDifferentStreams() {
		#expect(RadioStream.high.url != RadioStream.low.url)
	}
}
