import Foundation
import Testing
@testable import AlfajrFMKit

@MainActor @Suite struct RadioPlayerTests {
	@Test(arguments: [
		(NetworkKind.none, PlaybackSettings(), BlockReason.noNetwork),
		(.cellular, PlaybackSettings(useCellular: false), .cellularNotAllowed),
	])
	func playsNothingWhenBlocked(network: NetworkKind, settings: PlaybackSettings, reason: BlockReason) async throws {
		let (kinds, continuation) = AsyncStream.makeStream(of: NetworkKind.self)
		let player = RadioPlayer(settings: settings, networkKinds: kinds)
		continuation.yield(network)
		// Playing before the kind has arrived would open the real stream
		try #require(await eventually { player.network == network })

		player.play()
		#expect(player.state == .blocked(reason))

		player.stop()
		#expect(player.state == .stopped)
	}

	@Test(.enabled(if: ProcessInfo.processInfo.environment["ALFAJR_LIVE"] != nil))
	func playsTheLiveStream() async {
		let player = RadioPlayer()
		player.play()
		let playing = await eventually(within: .seconds(20)) { player.state == .playing }
		#expect(playing, "state: \(player.state)")
		player.stop()
	}

	private func eventually(within timeout: Duration = .seconds(2), _ condition: () -> Bool) async -> Bool {
		let deadline = ContinuousClock.now + timeout
		while !condition() {
			if ContinuousClock.now > deadline { return false }
			try? await Task.sleep(for: .milliseconds(10))
		}
		return true
	}
}
