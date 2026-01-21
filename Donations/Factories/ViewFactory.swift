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

    static func makeAppGuideView() -> UIViewController {
        let appGuideView = AppGuideView()
        return UIHostingController(rootViewController: appGuideView)
    }
}
