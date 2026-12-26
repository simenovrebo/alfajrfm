/// Why nothing may be played right now.
public enum BlockReason: Sendable {
	case noNetwork
	case cellularNotAllowed
}

/// What to play, given the settings and the network. Kept apart from the player so the rules can be tested.
public enum StreamChoice: Equatable, Sendable {
	case play(RadioStream)
	case blocked(BlockReason)

	public init(settings: PlaybackSettings, network: NetworkKind) {
		switch network {
		case .none:
			self = .blocked(.noNetwork)
		case .cellular where !settings.useCellular:
			self = .blocked(.cellularNotAllowed)
		case .cellular where settings.lowQualityOnCellular:
			self = .play(.low)
		case .cellular, .other:
			self = .play(settings.quality)
		}
	}
}
