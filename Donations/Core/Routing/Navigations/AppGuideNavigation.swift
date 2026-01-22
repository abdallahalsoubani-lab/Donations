import UIKit

class AppGuideNavigation: AppNavigation {
    func canHandle(route: String) -> Bool {
        route == "/app-guide"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        let appGuideViewController = ViewFactory.makeAppGuideView()
        let navigationController = UINavigationController(rootViewController: appGuideViewController)
        navigationController.isNavigationBarHidden = true

        Router.shared.window?.rootViewController = navigationController
    }
}
