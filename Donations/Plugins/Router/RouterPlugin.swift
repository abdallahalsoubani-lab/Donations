import UIKit

final class RouterPlugin: ApplicationService {
    private let navigations: [AppNavigation]

    init(navigations: [AppNavigation] = []) {
        self.navigations = navigations
    }

    func start() {
        Router.shared.register(navigations: navigations)
    }
}

protocol AppNavigation: AnyObject {
    func canHandle(route: String) -> Bool
    func handle(route: String, parameters: [String: Any]?)
}

final class Router {
    static let shared = Router()

    private var navigations: [AppNavigation] = []
    
    var window: UIWindow? {
        return UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }
    }

    func register(navigations: [AppNavigation]) {
        self.navigations = navigations
    }

    func navigate(to route: String, parameters: [String: Any]? = nil) {
        for navigation in navigations {
            if navigation.canHandle(route: route) {
                navigation.handle(route: route, parameters: parameters)
                return
            }
        }
        #if DEBUG
        print("Router: No navigation handler found for route: \(route)")
        #endif
    }
}
