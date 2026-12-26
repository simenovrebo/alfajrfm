import AlfajrFMKit
import Foundation

extension RadioPlayer.State {
	/// What the status line says, nil while playing: then the title or the station's name is shown.
	var message: LocalizedStringResource? {
		switch self {
		case .loading: "Loading…"
		case .stopped: "Stopped"
		case .paused: "Paused"
		case .blocked(.noNetwork): "Network unavailable. Please reconnect to the internet."
		case .blocked(.cellularNotAllowed): "Radio disabled on cellular network due to settings."
		case .failed: "Could not play the stream."
		case .playing: nil
		}
	}

	/// What VoiceOver says by itself when the state changes: only why the radio is silent when the listener did not
	/// ask for silence. The rest is heard, or was just spoken as the button that caused it.
	var announcement: LocalizedStringResource? {
		switch self {
		case .blocked, .failed: message
		case .loading, .stopped, .paused, .playing: nil
		}
	}
}
