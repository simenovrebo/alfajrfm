import AlfajrFMKit
import SwiftUI

struct PlayerView: View {
	@Environment(RadioPlayer.self) private var player

	private var isPlayingOrLoading: Bool {
		player.state == .playing || player.state == .loading
	}

	var body: some View {
		VStack(spacing: 20) {
			Image("Alaqsa")
				.resizable()
				.scaledToFit()
				.frame(maxWidth: 612)
				.accessibilityHidden(true)
			Text("Alaqsa, we are coming!")
			status
			controls
		}
		.multilineTextAlignment(.center)
		.padding()
		.frame(maxWidth: .infinity, maxHeight: .infinity)
	}

	@ViewBuilder private var status: some View {
		if let title = player.title {
			Text(verbatim: title)
		} else {
			switch player.state {
			case .loading: Text("Loading…")
			case .stopped: Text("Stopped")
			case .paused: Text("Paused")
			case .blocked(.noNetwork): Text("Network unavailable. Please reconnect to the internet.")
			case .blocked(.cellularNotAllowed): Text("Radio disabled on cellular network due to settings.")
			case .failed: Text("Could not play the stream.")
			case .playing: Text(verbatim: Station.name)
			}
		}
	}

	private var controls: some View {
		HStack(spacing: 40) {
			Button("Play", systemImage: "play.fill") { player.play() }
				.disabled(isPlayingOrLoading)
			Button("Pause", systemImage: "pause.fill") { player.pause() }
				.disabled(!isPlayingOrLoading)
			Button("Stop", systemImage: "stop.fill") { player.stop() }
				.disabled(player.state == .stopped)
			ShareLink(item: StationLink.share.url) {
				Label("Share", systemImage: "square.and.arrow.up")
			}
		}
		// Playback controls keep their order and direction in right-to-left languages, like the play symbol itself
		.environment(\.layoutDirection, .leftToRight)
		.labelStyle(.iconOnly)
		// Icons alone at body size are too small to hit on a phone
		.font(.title)
	}
}

#Preview {
	PlayerView()
		.environment(RadioPlayer())
}
