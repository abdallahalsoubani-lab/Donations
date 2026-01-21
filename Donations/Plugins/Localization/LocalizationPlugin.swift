import Foundation

final class LocalizationPlugin: ApplicationService {
    private let shouldReloadViews: Bool

    init(shouldReloadViews: Bool = false) {
        self.shouldReloadViews = shouldReloadViews
    }

    func start() {
        // Set default language
        let languageKey = "appLanguage"
        if UserDefaults.standard.string(forKey: languageKey) == nil {
            UserDefaults.standard.set("ar", forKey: languageKey)
        }
    }
}
