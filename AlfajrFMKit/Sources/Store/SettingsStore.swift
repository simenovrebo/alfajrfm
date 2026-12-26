import Foundation

/// Keeps the playback settings between launches. Not `Sendable`, because `UserDefaults` is not.
public struct SettingsStore {
	private enum Key {
		static let quality = "quality"
		static let useCellular = "useCellular"
		static let lowQualityOnCellular = "lowQualityOnCellular"
	}

	private let defaults: UserDefaults

	public init(defaults: UserDefaults = .standard) {
		self.defaults = defaults
	}

	/// A key that is missing or unreadable gives the default, so a first launch needs no setup
	public func load() -> PlaybackSettings {
		var settings = PlaybackSettings()
		if let quality = defaults.string(forKey: Key.quality).flatMap(RadioStream.init(rawValue:)) {
			settings.quality = quality
		}
		if let useCellular = defaults.object(forKey: Key.useCellular) as? Bool {
			settings.useCellular = useCellular
		}
		if let low = defaults.object(forKey: Key.lowQualityOnCellular) as? Bool {
			settings.lowQualityOnCellular = low
		}
		return settings
	}

	public func save(_ settings: PlaybackSettings) {
		defaults.set(settings.quality.rawValue, forKey: Key.quality)
		defaults.set(settings.useCellular, forKey: Key.useCellular)
		defaults.set(settings.lowQualityOnCellular, forKey: Key.lowQualityOnCellular)
	}
}
