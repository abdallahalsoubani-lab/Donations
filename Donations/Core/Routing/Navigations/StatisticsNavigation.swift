import UIKit

class StatisticsNavigation: AppNavigation {
    func canHandle(route: String) -> Bool {
        route == "/statistics"
    }

    func handle(route: String, parameters: [String: Any]? = nil) {
        let statisticsViewController = ViewFactory.makeStatisticsView()
        let navigationController = UINavigationController(rootViewController: statisticsViewController)
        navigationController.isNavigationBarHidden = true

        Router.shared.window?.rootViewController = navigationController
    }
}
