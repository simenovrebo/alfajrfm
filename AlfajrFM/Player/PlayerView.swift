import AlfajrFMKit
import SwiftUI

struct PlayerView: View {
	@Environment(RadioPlayer.self) private var player

	private var isPlayingOrLoading: Bool {
		player.state == .playing || player.state == .loading
	}

	var body: some View {
		// Scrolls when the text is set very large and no longer fits; otherwise the content is centred as before
		GeometryReader { proxy in
			ScrollView {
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
				.frame(maxWidth: .infinity, minHeight: proxy.size.height)
			}
			.scrollBounceBehavior(.basedOnSize)
		}
	}

	@ViewBuilder private var status: some View {
		if let title = player.title {
			Text(verbatim: title)
		} else if let message = player.state.message {
			Text(message)
		} else {
			Text(verbatim: Station.name)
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
