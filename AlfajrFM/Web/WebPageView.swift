import SwiftUI
import WebKit

/// One web page, with what to show while it loads and when it cannot be loaded.
struct WebPageView: View {
	let url: URL

	private enum Phase {
		case idle, loading, loaded, failed
	}

	@State private var page = WebPage()
	@State private var phase = Phase.idle

	var body: some View {
		Group {
			if phase == .failed {
				ContentUnavailableView {
					Label("Could not load the page", systemImage: "wifi.exclamationmark")
				} actions: {
					Button("Try Again") { load() }
				}
			} else {
				WebView(page)
					.overlay {
						if phase == .loading {
							ProgressView("Loading…")
						}
					}
			}
		}
		// Only the first time: coming back to the tab must keep the page where the reader left it
		.onAppear {
			if phase == .idle {
				load()
			}
		}
	}

	private func load() {
		phase = .loading
		// Not .task, which is cancelled when the reader leaves the tab and would cut the load short
		Task {
			do {
				for try await event in page.load(url) where event == .finished {
					break
				}
				phase = .loaded
			} catch {
				phase = .failed
			}
		}
	}
}

#Preview {
	WebPageView(url: URL(string: "https://www.apple.com/")!)
}
