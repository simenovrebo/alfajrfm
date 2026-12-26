import AlfajrFMKit
import SwiftUI

@main
struct AlfajrFMApp: App {
	@State private var player = RadioPlayer(settings: SettingsStore().load())
	/// Kept here, so that a view that reappears or a new window does not undo the listener's pause or stop
	@State private var hasStarted = false

	var body: some Scene {
		WindowGroup {
			RootView()
				.environment(player)
				.task {
					guard !hasStarted else { return }
					hasStarted = true
					player.play()
				}
		}
	}
}
