import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else {
            return
        }

        let window = UIWindow(windowScene: windowScene)
        window.windowLevel = .normal
        self.window = window
        
        // Set the root view controller
        let rootView = ViewFactory.makeRootView()
        let navigationController = UINavigationController(rootViewController: rootView)
        navigationController.isNavigationBarHidden = true
        window.rootViewController = navigationController
        
        window.makeKeyAndVisible()

        let appDelegate = UIApplication.shared.delegate as? PluggableApplicationDelegate
        appDelegate?.window = window
    }
}
