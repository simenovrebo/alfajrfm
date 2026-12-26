import AlfajrFMKit
import SwiftUI

/// The app's root. It shows the player; the tabs and the settings come here.
struct RootView: View {
	var body: some View {
		PlayerView()
	}
}

#Preview {
	RootView()
		.environment(RadioPlayer())
}
