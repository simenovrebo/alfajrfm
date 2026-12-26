import AlfajrFMKit
import SwiftUI

/// The skeleton's only view: the station's name. The player, the tabs and the settings replace it.
struct RootView: View {
	var body: some View {
		Text(verbatim: "Alfajr FM")
			.font(.largeTitle)
			.padding()
	}
}

#Preview {
	RootView()
}
