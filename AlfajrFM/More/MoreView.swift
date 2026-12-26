#if os(iOS)
import SwiftUI

/// What does not have a tab of its own. On the Mac the settings are in the app menu instead, so there is no More tab.
struct MoreView: View {
	var body: some View {
		NavigationStack {
			List {
				NavigationLink("Settings") {
					SettingsView()
				}
			}
			.navigationTitle("More")
		}
	}
}

#Preview {
	MoreView()
}
#endif
