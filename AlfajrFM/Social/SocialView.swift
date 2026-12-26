import AlfajrFMKit
import SwiftUI

struct SocialView: View {
	var body: some View {
		VStack {
			Link("Follow on Twitter", destination: StationLink.twitter.url)
			Link("Connect on Facebook", destination: StationLink.facebook.url)
		}
		.buttonStyle(.bordered)
		.controlSize(.large)
		.frame(maxWidth: .infinity, maxHeight: .infinity)
	}
}

#Preview {
	SocialView()
}
