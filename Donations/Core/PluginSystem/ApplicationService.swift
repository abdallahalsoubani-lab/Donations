import UIKit
import Foundation

/// Protocol for application services that can be registered and started during app launch
public protocol ApplicationService: AnyObject {
    /// Called when the service should initialize
    func start()

    /// Called when the service should clean up
    func stop()
}

/// Default implementation with empty stop method
extension ApplicationService {
    func stop() {
        // Default: do nothing
    }
}
