import UIKit

class AppGuideNavigation: AppNavigation {
    weak var window: UIWindow?

    func canHandle(route: String) -> Bool {
        route == "/app-guide"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        let appGuideViewController = ViewFactory.makeAppGuideView()
        let navigationController = UINavigationController(rootViewController: appGuideViewController)
        navigationController.isNavigationBarHidden = true

        window?.rootViewController = navigationController
    }
}
