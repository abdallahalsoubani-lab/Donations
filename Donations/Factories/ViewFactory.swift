import UIKit
import SwiftUI

final class ViewFactory {
    static func makeRootView() -> UIViewController {
        let homeView = HomeView()
        return UIHostingController(rootViewController: homeView)
    }

    static func makeHomeView() -> UIViewController {
        let homeView = HomeView()
        return UIHostingController(rootViewController: homeView)
    }

    static func makeCampaignsView() -> UIViewController {
        let campaignsView = CampaignsView()
        return UIHostingController(rootViewController: campaignsView)
    }

    static func makeStatisticsView() -> UIViewController {
        let statisticsView = StatisticsView()
        return UIHostingController(rootViewController: statisticsView)
    }

    static func makeProfileView() -> UIViewController {
        let profileView = ProfileView()
        return UIHostingController(rootViewController: profileView)
    }

    static func makeAppGuideView() -> UIViewController {
        let appGuideView = AppGuideView()
        return UIHostingController(rootViewController: appGuideView)
    }
}
