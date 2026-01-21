import UIKit

class AuthenticationAppNavigation: AppNavigation {
    func canHandle(route: String) -> Bool {
        route.hasPrefix("/auth")
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        // Authentication navigation
    }
}
