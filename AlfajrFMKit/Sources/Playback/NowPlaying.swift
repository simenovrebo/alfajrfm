import MediaPlayer

/// Shows the station on the lock screen and in Control Center, and takes the commands that come from there and from
/// the media keys. There is no artwork, because that needs UIKit or AppKit.
@MainActor
final class NowPlaying {
	/// What `addTarget` returned, needed to remove the handlers again
	private var targets: [(command: MPRemoteCommand, token: Any)] = []

	init(
		play: @escaping @MainActor @Sendable () -> Void,
		pause: @escaping @MainActor @Sendable () -> Void,
		togglePlayPause: @escaping @MainActor @Sendable () -> Void,
		stop: @escaping @MainActor @Sendable () -> Void
	) {
		let center = MPRemoteCommandCenter.shared()
		add(center.playCommand, play)
		add(center.pauseCommand, pause)
		add(center.togglePlayPauseCommand, togglePlayPause)
		add(center.stopCommand, stop)
	}

	isolated deinit {
		for target in targets {
			target.command.removeTarget(target.token)
		}
	}

	func update(state: RadioPlayer.State, title: String?) {
		let center = MPNowPlayingInfoCenter.default()
		if state == .stopped {
			center.nowPlayingInfo = nil
		} else {
			var info: [String: Any] = [
				MPMediaItemPropertyTitle: title ?? Station.name,
				MPNowPlayingInfoPropertyIsLiveStream: true,
			]
			if title != nil {
				info[MPMediaItemPropertyArtist] = Station.name
			}
			center.nowPlayingInfo = info
		}
		switch state {
		case .playing, .loading: center.playbackState = .playing
		case .paused: center.playbackState = .paused
		case .stopped, .blocked, .failed: center.playbackState = .stopped
		}
	}

	private func add(_ command: MPRemoteCommand, _ action: @escaping @MainActor @Sendable () -> Void) {
		// The system may call from any thread, so the handler must not inherit the main actor
		let token = command.addTarget { @Sendable _ in
			Task { @MainActor in action() }
			return .success
		}
		targets.append((command, token))
	}
}
