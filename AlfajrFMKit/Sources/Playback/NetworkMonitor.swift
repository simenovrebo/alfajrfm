import Foundation
import Network

extension NetworkKind {
	/// The two facts about a path that matter, taken apart from `NWPath` so they can be tested without a network
	init(satisfied: Bool, cellular: Bool) {
		if !satisfied {
			self = .none
		} else {
			self = cellular ? .cellular : .other
		}
	}
}

/// Follows the system's network path.
public struct NetworkMonitor: Sendable {
	public init() {}

	/// The current kind, then one value per path update. Each stream has its own monitor, which stops with the stream.
	public func kinds() -> AsyncStream<NetworkKind> {
		AsyncStream(bufferingPolicy: .bufferingNewest(1)) { continuation in
			let monitor = NWPathMonitor()
			monitor.pathUpdateHandler = { path in
				continuation.yield(NetworkKind(satisfied: path.status == .satisfied, cellular: path.usesInterfaceType(.cellular)))
			}
			continuation.onTermination = { _ in monitor.cancel() }
			monitor.start(queue: DispatchQueue(label: "AlfajrFMKit.NetworkMonitor"))
		}
	}
}
