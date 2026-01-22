import UIKit

@main
final class AppDelegate: PluggableApplicationDelegate {
    override func services() -> [ApplicationService] {
        [
//            FirebasePlugin(),
            NotificationPlugin(),
            WindowPlugin(
                delegate: self,
                rootViewController: ViewFactory.makeRootView(),
                isNavigationBarHidden: true
            ),
            LocalizationPlugin(shouldReloadViews: false),
            ThemePlugin(theme: AppTheme()),
            SecurityPlugin(window: window, isRelease: AppEnvironment.shared.isRelease),
            KeyboardPlugin(),
            RouterPlugin(navigations: [
                LaunchAppNavigation(),
                AuthenticationAppNavigation(),
                HomeNavigation(),
                CampaignsNavigation(),
                StatisticsNavigation(),
                ProfileNavigation(),
                CustomAlertNavigation(),
                AppGuideNavigation()
            ])
        ]
    }
}
