import UIKit

class ProfileNavigation: AppNavigation {
    func canHandle(route: String) -> Bool {
        route == "/account"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        let profileViewController = ViewFactory.makeProfileView()
        let navigationController = UINavigationController(rootViewController: profileViewController)
        navigationController.isNavigationBarHidden = true

        Router.shared.window?.rootViewController = navigationController
    }
}
