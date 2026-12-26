import SwiftUI

struct AboutView: View {
	var body: some View {
		VStack {
			Text("Alfajr FM Copyright ©")
			Text(verbatim: "Alfajr FM Radio")
			// The label and the data are apart, so that only the label is translated and only the data is a link
			HStack(spacing: 4) {
				Text("Phone:")
				Link(destination: URL(string: "tel:+447061200050")!) {
					// Read digit by digit: as one number it is "four hundred and forty-seven billion…"
					Text(verbatim: "+447061200050")
						.speechSpellsOutCharacters()
				}
			}
			// One stop for VoiceOver per row, read as "Phone: …, link", not a loose label and then a loose link
			.accessibilityElement(children: .combine)
			HStack(spacing: 4) {
				Text("site:")
				Link(destination: URL(string: "http://www.alfajrfm.com")!) {
					Text(verbatim: "http://www.alfajrfm.com")
				}
			}
			.accessibilityElement(children: .combine)
			HStack(spacing: 4) {
				Text("email:")
				Link(destination: URL(string: "mailto:pr@vobradio.org")!) {
					Text(verbatim: "pr@vobradio.org")
				}
			}
			.accessibilityElement(children: .combine)
		}
		.textSelection(.enabled)
		.multilineTextAlignment(.center)
		.padding()
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.navigationTitle("About")
	}
}

#Preview {
	AboutView()
}
