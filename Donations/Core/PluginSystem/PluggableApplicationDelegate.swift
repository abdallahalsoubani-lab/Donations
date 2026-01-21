import UIKit

/// Base class for application delegate with plugin support
open class PluggableApplicationDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
    private var services: [ApplicationService] = []

    /// Override this method to provide your application services
    open func services() -> [ApplicationService] {
        return []
    }

    // MARK: - UIApplicationDelegate

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        services = self.services()
        services.forEach { $0.start() }
        return true
    }

    func applicationWillTerminate(_ application: UIApplication) {
        services.forEach { $0.stop() }
    }

    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        let sceneConfig = UISceneConfiguration(name: nil, sessionRole: connectingSceneSession.role)
        sceneConfig.delegateClass = SceneDelegate.self
        return sceneConfig
    }
}
