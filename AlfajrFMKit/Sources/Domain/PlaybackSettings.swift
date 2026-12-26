/// What the listener has chosen about how the station is played.
public struct PlaybackSettings: Equatable, Sendable {
	/// Used when nothing about the network says otherwise
	public var quality: RadioStream
	public var useCellular: Bool
	/// Saves the listener's data plan, whatever `quality` says
	public var lowQualityOnCellular: Bool

	public init(quality: RadioStream = .high, useCellular: Bool = true, lowQualityOnCellular: Bool = true) {
		self.quality = quality
		self.useCellular = useCellular
		self.lowQualityOnCellular = lowQualityOnCellular
	}
}
