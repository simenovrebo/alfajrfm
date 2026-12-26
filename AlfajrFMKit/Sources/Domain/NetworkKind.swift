/// The network as far as the choice of stream cares about it.
public enum NetworkKind: Sendable {
	case none
	case cellular
	/// Wi-Fi, wired and anything else that is not cellular
	case other
}
