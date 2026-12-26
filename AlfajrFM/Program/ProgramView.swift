import AlfajrFMKit
import SwiftUI

struct ProgramView: View {
	var body: some View {
		WebPageView(url: StationLink.program.url)
	}
}

#Preview {
	ProgramView()
}
