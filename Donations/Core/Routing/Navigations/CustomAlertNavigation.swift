import UIKit

class CustomAlertNavigation: AppNavigation {
    func canHandle(route: String) -> Bool {
        route.hasPrefix("/alert")
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        // Custom alert navigation
    }
}
