import UIKit
import SwiftUI

final class ViewFactory {
    static func makeRootView() -> UIViewController {
        let homeView = HomeView()
        return UIHostingController(rootView: homeView)
    }

    static func makeHomeView() -> UIViewController {
        let homeView = HomeView()
        return UIHostingController(rootView: homeView)
    }

    static func makeCampaignsView() -> UIViewController {
        let campaignsView = CampaignsView()
        return UIHostingController(rootView: campaignsView)
    }

    static func makeStatisticsView() -> UIViewController {
        let statisticsView = StatisticsView()
        return UIHostingController(rootView: statisticsView)
    }

    static func makeProfileView() -> UIViewController {
        let profileView = ProfileView()
        return UIHostingController(rootView: profileView)
    }

    static func makeAppGuideView() -> UIViewController {
        let appGuideView = AppGuideView()
        return UIHostingController(rootView: appGuideView)
    }
}
