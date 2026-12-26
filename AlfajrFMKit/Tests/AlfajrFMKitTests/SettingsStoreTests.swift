import Foundation
import Testing
@testable import AlfajrFMKit

@Suite struct SettingsStoreTests {
	@Test func defaultsWhenEmptyAndKeepsWhatIsSaved() throws {
		let name = "AlfajrFMKitTests.\(UUID().uuidString)"
		let defaults = try #require(UserDefaults(suiteName: name))
		defer { defaults.removePersistentDomain(forName: name) }
		let store = SettingsStore(defaults: defaults)

		#expect(store.load() == PlaybackSettings())

		// None of these is the default, so a value that is not read back shows
		let changed = PlaybackSettings(quality: .low, useCellular: false, lowQualityOnCellular: false)
		store.save(changed)
		#expect(store.load() == changed)
	}
}
