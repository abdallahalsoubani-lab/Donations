import UIKit

class CampaignsNavigation: AppNavigation {
    weak var window: UIWindow?

    func canHandle(route: String) -> Bool {
        route == "/campaigns"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        let campaignsViewController = ViewFactory.makeCampaignsView()
        let navigationController = UINavigationController(rootViewController: campaignsViewController)
        navigationController.isNavigationBarHidden = true

        window?.rootViewController = navigationController
    }
}
