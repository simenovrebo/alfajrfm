import Foundation

/// The streams the station sends, one per quality.
public enum RadioStream: String, CaseIterable, Sendable {
	/// MP3, 128 kbit/s
	case high
	/// AAC, 96 kbit/s
	case low

	public var url: URL {
		switch self {
		case .high: URL(string: "https://live.atyaf.co/listen/shabab/stream")!
		case .low: URL(string: "https://live.atyaf.co/listen/shabab/stream.aac")!
		}
	}
}
