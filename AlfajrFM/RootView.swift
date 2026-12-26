import AlfajrFMKit
import SwiftUI

/// The app's root: one tab per section, the same on both platforms.
struct RootView: View {
	var body: some View {
		TabView {
			Tab("Home", systemImage: "house") {
				PlayerView()
			}
			Tab("News", systemImage: "newspaper") {
				NewsView()
			}
			Tab("Program", systemImage: "calendar") {
				ProgramView()
			}
			Tab("Social", systemImage: "person.2") {
				SocialView()
			}
			Tab("More", systemImage: "ellipsis") {
				MoreView()
			}
		}
	}
}

#Preview {
	RootView()
		.environment(RadioPlayer())
}
