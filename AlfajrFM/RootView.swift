import AlfajrFMKit
import SwiftUI

/// The app's root: the player, and on iOS a More tab with the settings. The remaining tabs come here.
struct RootView: View {
	var body: some View {
		#if os(iOS)
		TabView {
			Tab("Home", systemImage: "house") {
				PlayerView()
			}
			Tab("More", systemImage: "ellipsis") {
				MoreView()
			}
		}
		#else
		PlayerView()
		#endif
	}
}

#Preview {
	RootView()
		.environment(RadioPlayer())
}
