import UIKit
import SwiftUI

final class WindowPlugin: ApplicationService {
    private let delegate: UIApplicationDelegate?
    private let rootViewController: UIViewController
    private let isNavigationBarHidden: Bool

    init(
        delegate: UIApplicationDelegate? = nil,
        rootViewController: UIViewController,
        isNavigationBarHidden: Bool = true
    ) {
        self.delegate = delegate
        self.rootViewController = rootViewController
        self.isNavigationBarHidden = isNavigationBarHidden
    }

    func start() {
        guard let delegate = delegate as? PluggableApplicationDelegate, let window = delegate.window else {
            return
        }

        let navigationController = UINavigationController(rootViewController: rootViewController)
        navigationController.isNavigationBarHidden = isNavigationBarHidden
        window.rootViewController = navigationController
    }
}
