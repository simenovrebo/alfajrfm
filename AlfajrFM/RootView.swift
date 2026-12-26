import AlfajrFMKit
import SwiftUI

/// The app's root: one tab per section that is shown, the same on both platforms.
struct RootView: View {
	@Environment(RadioPlayer.self) private var player

	var body: some View {
		TabView {
			Tab("Home", systemImage: "house") {
				PlayerView()
			}
			// News (NewsView) and Program (ProgramView) are left out: the station's addresses for them no longer
			// answer, and a tab that only shows an error is worse than no tab. They go back here, between Home and
			// Social, when StationLink has addresses that work.
			Tab("Social", systemImage: "person.2") {
				SocialView()
			}
			Tab("More", systemImage: "ellipsis") {
				MoreView()
			}
		}
		// The app is made for blind listeners. VoiceOver's two-finger double tap starts and pauses the radio from any
		// tab, without finding a button first. The Mac has no such gesture: there the media keys do it.
		#if os(iOS)
		.accessibilityAction(.magicTap) {
			player.togglePlayPause()
		}
		#endif
		// Silence has no other sign for someone who cannot see the status line, whichever tab is open
		.onChange(of: player.state) { _, state in
			if let announcement = state.announcement {
				AccessibilityNotification.Announcement(String(localized: announcement)).post()
			}
		}
	}
}

#Preview {
	RootView()
		.environment(RadioPlayer())
}
