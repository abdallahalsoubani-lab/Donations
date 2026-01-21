import UIKit

class StatisticsNavigation: AppNavigation {
    weak var window: UIWindow?

    func canHandle(route: String) -> Bool {
        route == "/statistics"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        let statisticsViewController = ViewFactory.makeStatisticsView()
        let navigationController = UINavigationController(rootViewController: statisticsViewController)
        navigationController.isNavigationBarHidden = true

        window?.rootViewController = navigationController
    }
}
