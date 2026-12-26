import SwiftUI

/// What does not have a tab of its own.
struct MoreView: View {
	var body: some View {
		NavigationStack {
			List {
				NavigationLink("About") {
					AboutView()
				}
				// On the Mac the settings are in the app menu instead
				#if os(iOS)
				NavigationLink("Settings") {
					SettingsView()
				}
				#endif
			}
			.navigationTitle("More")
		}
	}
}

#Preview {
	MoreView()
}
