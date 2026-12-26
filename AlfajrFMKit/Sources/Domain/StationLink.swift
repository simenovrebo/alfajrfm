import Foundation

/// The station's web addresses. They are the original app's, kept on purpose even where they no longer answer.
public enum StationLink: CaseIterable, Sendable {
	case share, news, program, twitter, facebook, about

	public var url: URL {
		switch self {
		case .share: URL(string: "http://www.alfajrfm.com/")!
		case .news: URL(string: "http://radio.alresalah.ps/m/")!
		case .program: URL(string: "http://www.alfajrfm.com/")!
		case .twitter: URL(string: "http://twitter.com/radioalresalah")!
		case .facebook: URL(string: "http://facebook.com/alfajrfm")!
		case .about: URL(string: "http://www.alfajrfm.com/about")!
		}
	}
}
