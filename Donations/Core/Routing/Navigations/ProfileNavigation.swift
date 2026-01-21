import UIKit

class ProfileNavigation: AppNavigation {
    weak var window: UIWindow?

    func canHandle(route: String) -> Bool {
        route == "/account"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        let profileViewController = ViewFactory.makeProfileView()
        let navigationController = UINavigationController(rootViewController: profileViewController)
        navigationController.isNavigationBarHidden = true

        window?.rootViewController = navigationController
    }
}
