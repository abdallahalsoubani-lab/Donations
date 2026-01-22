import UIKit

/// Base class for application delegate with plugin support
open class PluggableApplicationDelegate: UIResponder, UIApplicationDelegate {
    public var window: UIWindow?
    private var appServices: [ApplicationService] = []

    /// Override this method to provide your application services
    open func services() -> [ApplicationService] {
        return []
    }

    // MARK: - UIApplicationDelegate

    public func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        appServices = self.services()
        appServices.forEach { $0.start() }
        return true
    }

    public func applicationWillTerminate(_ application: UIApplication) {
        appServices.forEach { $0.stop() }
    }

    public func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        let sceneConfig = UISceneConfiguration(name: nil, sessionRole: connectingSceneSession.role)
        sceneConfig.delegateClass = SceneDelegate.self
        return sceneConfig
    }
}
