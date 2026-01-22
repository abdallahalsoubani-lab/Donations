import UIKit

class HomeNavigation: AppNavigation {
    func canHandle(route: String) -> Bool {
        route == "/home"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        let homeViewController = ViewFactory.makeHomeView()
        let navigationController = UINavigationController(rootViewController: homeViewController)
        navigationController.isNavigationBarHidden = true

        Router.shared.window?.rootViewController = navigationController
    }
}
