import AlfajrFMKit
import SwiftUI

/// The playback settings. A change takes effect at once, also while the radio plays.
struct SettingsView: View {
	@Environment(RadioPlayer.self) private var player

	var body: some View {
		@Bindable var player = player
		Form {
			Picker("Streaming Quality", selection: $player.settings.quality) {
				Text("High").tag(RadioStream.high)
				Text("Low").tag(RadioStream.low)
			}
			.pickerStyle(.segmented)
			// A Mac has no cellular network, so these two would do nothing there
			#if os(iOS)
			Toggle("Use cellular network", isOn: $player.settings.useCellular)
			Toggle("Always use low quality on cellular", isOn: $player.settings.lowQualityOnCellular)
				.disabled(!player.settings.useCellular)
			#endif
		}
		.formStyle(.grouped)
		.navigationTitle("Settings")
		#if os(macOS)
		.frame(width: 420)
		.fixedSize()
		#endif
	}
}

#Preview {
	SettingsView()
		.environment(RadioPlayer())
}
