import Testing
@testable import AlfajrFMKit

@Suite struct StreamChoiceTests {
	@Test(arguments: [
		(PlaybackSettings(), NetworkKind.none, StreamChoice.blocked(.noNetwork)),
		(PlaybackSettings(useCellular: false), .cellular, .blocked(.cellularNotAllowed)),
		(PlaybackSettings(), .cellular, .play(.low)),
		(PlaybackSettings(lowQualityOnCellular: false), .cellular, .play(.high)),
		(PlaybackSettings(useCellular: false), .other, .play(.high)),
		(PlaybackSettings(quality: .low), .other, .play(.low)),
	])
	func choosesByTheRules(settings: PlaybackSettings, network: NetworkKind, expected: StreamChoice) {
		#expect(StreamChoice(settings: settings, network: network) == expected)
	}
}
