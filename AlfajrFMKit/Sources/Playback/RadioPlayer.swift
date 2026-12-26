import AVFoundation
import Observation

/// Plays the station. It remembers whether the listener wants to hear it, so that it can follow the network and
/// the settings on its own.
@MainActor @Observable
public final class RadioPlayer {
	public enum State: Equatable, Sendable {
		case stopped, loading, playing, paused
		case blocked(BlockReason)
		case failed
	}

	public private(set) var state: State = .stopped {
		didSet { updateNowPlaying() }
	}

	/// The "now playing" text the stream sends along with the audio
	public private(set) var title: String? {
		didSet { updateNowPlaying() }
	}

	public var settings: PlaybackSettings {
		didSet { followChoice() }
	}

	/// The latest network seen, nil until the first value arrives. Nothing is played before that: guessing would
	/// start the stream on cellular at launch for a listener who has turned cellular off.
	private(set) var network: NetworkKind?

	@ObservationIgnored private var wantsToPlay = false
	@ObservationIgnored private let player = AVPlayer()
	/// The stream of the player's current item, nil when there is none
	@ObservationIgnored private var loadedStream: RadioStream?
	@ObservationIgnored private var observations: [NSKeyValueObservation] = []
	/// The metadata output holds its delegate weakly
	@ObservationIgnored private var metadataReceiver: MetadataReceiver?
	@ObservationIgnored private var networkTask: Task<Void, Never>?
	/// Optional only because its commands capture the player, which must be initialised first
	@ObservationIgnored private var nowPlaying: NowPlaying?

	public init(settings: PlaybackSettings = PlaybackSettings(), networkKinds: AsyncStream<NetworkKind> = NetworkMonitor().kinds()) {
		self.settings = settings
		networkTask = Task { [weak self] in
			for await kind in networkKinds {
				guard let self else { return }
				network = kind
				followChoice()
			}
		}
		nowPlaying = NowPlaying(
			play: { [weak self] in self?.play() },
			pause: { [weak self] in self?.pause() },
			togglePlayPause: { [weak self] in self?.togglePlayPause() },
			stop: { [weak self] in self?.stop() }
		)
	}

	isolated deinit {
		networkTask?.cancel()
		unload()
	}

	public func play() {
		wantsToPlay = true
		// A failed item never recovers, so asking again starts over
		if state == .failed {
			unload()
		}
		followChoice()
	}

	public func pause() {
		// Nothing is loaded while blocked, so there is nothing to pause: `stop()` ends the wait for the network
		guard wantsToPlay, loadedStream != nil, state != .failed else { return }
		wantsToPlay = false
		player.pause()
		state = .paused
	}

	public func stop() {
		wantsToPlay = false
		unload()
		state = .stopped
	}

	/// Media keys, headsets and VoiceOver's two-finger double tap send one command for both
	public func togglePlayPause() {
		if state == .playing || state == .loading {
			pause()
		} else {
			play()
		}
	}

	private func updateNowPlaying() {
		nowPlaying?.update(state: state, title: title)
	}

	/// Brings the audio in line with what the settings and the network allow
	private func followChoice() {
		guard wantsToPlay else { return }
		guard let network else {
			// The first network value calls this again
			state = .loading
			return
		}
		switch StreamChoice(settings: settings, network: network) {
		case .blocked(let reason):
			unload()
			state = .blocked(reason)
		case .play(let stream):
			if stream != loadedStream {
				load(stream)
			} else if state == .paused {
				resume()
			}
		}
	}

	private func load(_ stream: RadioStream) {
		unload()
		guard activateAudioSession() else {
			state = .failed
			return
		}

		let item = AVPlayerItem(url: stream.url)
		let receiver = MetadataReceiver { [weak self, weak item] title in
			// A title that was still on its way when the item was replaced is stale
			guard let self, let item, player.currentItem === item else { return }
			self.title = title
		}
		let output = AVPlayerItemMetadataOutput(identifiers: nil)
		output.setDelegate(receiver, queue: .main)
		item.add(output)
		metadataReceiver = receiver
		loadedStream = stream
		player.replaceCurrentItem(with: item)

		// KVO calls back on any thread. What the player says is read again on the main actor, so order does not matter.
		let changed: @Sendable () -> Void = { [weak self] in
			Task { @MainActor in self?.followPlayer() }
		}
		observations = [
			item.observe(\.status) { @Sendable _, _ in changed() },
			player.observe(\.timeControlStatus) { @Sendable _, _ in changed() },
		]

		state = .loading
		player.play()
	}

	private func resume() {
		guard activateAudioSession() else {
			state = .failed
			return
		}
		state = .loading
		player.play()
		// Nothing is observed if the player was already playing
		followPlayer()
	}

	private func unload() {
		for observation in observations {
			observation.invalidate()
		}
		observations = []
		player.pause()
		player.replaceCurrentItem(with: nil)
		metadataReceiver = nil
		loadedStream = nil
		title = nil
	}

	private func followPlayer() {
		guard let item = player.currentItem else { return }
		if item.status == .failed {
			state = .failed
			return
		}
		switch player.timeControlStatus {
		case .waitingToPlayAtSpecifiedRate:
			state = .loading
		case .playing:
			state = .playing
		case .paused:
			// Paused by someone else, such as a phone call: do not start again on the next network change
			wantsToPlay = false
			state = .paused
		@unknown default:
			break
		}
	}

	private func activateAudioSession() -> Bool {
		#if os(iOS)
		do {
			let session = AVAudioSession.sharedInstance()
			try session.setCategory(.playback)
			try session.setActive(true)
		} catch {
			return false
		}
		#endif
		return true
	}
}

/// Takes the stream title out of the timed metadata. A class of its own, because the delegate must be an `NSObject`.
private final class MetadataReceiver: NSObject, AVPlayerItemMetadataOutputPushDelegate {
	private let receive: @MainActor @Sendable (String?) -> Void

	init(receive: @escaping @MainActor @Sendable (String?) -> Void) {
		self.receive = receive
	}

	func metadataOutput(
		_ output: AVPlayerItemMetadataOutput,
		didOutputTimedMetadataGroups groups: [AVTimedMetadataGroup],
		from track: AVPlayerItemTrack?
	) {
		let found = groups.flatMap(\.items).last { $0.identifier == .icyMetadataStreamTitle || $0.commonKey == .commonKeyTitle }
		guard let found else { return }
		// `AVMetadataItem` is not marked `Sendable`, and its value can only be loaded asynchronously. Handing it over
		// is safe: it is immutable, and nothing here touches it afterwards.
		nonisolated(unsafe) let item = found
		let receive = receive
		Task { @MainActor in
			let text = try? await item.load(.stringValue)
			let trimmed = text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
			receive(trimmed.isEmpty ? nil : trimmed)
		}
	}
}
