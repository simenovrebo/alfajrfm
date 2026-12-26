import AlfajrFMKit
import SwiftUI

struct NewsView: View {
	var body: some View {
		WebPageView(url: StationLink.news.url)
	}
}

#Preview {
	NewsView()
}
