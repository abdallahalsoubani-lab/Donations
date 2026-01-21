import Foundation

struct AppEnvironment {
    static let shared = AppEnvironment()

    let apiBaseURL: String
    let appName: String
    let appDisplayName: String
    let clientName: String
    let appIdentifier: String
    let bankCode: String

    init() {
        self.apiBaseURL = Bundle.main.infoDictionary?["API_BASE_URL"] as? String ?? "https://api.donations.com"
        self.appName = Bundle.main.infoDictionary?["APP_NAME"] as? String ?? "Donations"
        self.appDisplayName = Bundle.main.infoDictionary?["APP_DISPLAY_NAME"] as? String ?? "Donations"
        self.clientName = Bundle.main.infoDictionary?["CLIENT_NAME"] as? String ?? "PROD"
        self.appIdentifier = Bundle.main.bundleIdentifier ?? "com.alsoubani.donations"
        self.bankCode = Bundle.main.infoDictionary?["BANK_CODE"] as? String ?? "PROD"
    }

    var isDebug: Bool {
        #if DEBUG
        return true
        #else
        return false
        #endif
    }

    var isRelease: Bool {
        #if RELEASE
        return true
        #else
        return false
        #endif
    }

    var isStaging: Bool {
        #if STAGING
        return true
        #else
        return false
        #endif
    }
}
