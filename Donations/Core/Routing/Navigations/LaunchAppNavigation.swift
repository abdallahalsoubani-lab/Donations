import UIKit

class LaunchAppNavigation: AppNavigation {
    func canHandle(route: String) -> Bool {
        route == "/launch"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        // Launch navigation - shows initial screen
        let homeViewController = ViewFactory.makeRootView()
        let navigationController = UINavigationController(rootViewController: homeViewController)
        navigationController.isNavigationBarHidden = true
    }
}
