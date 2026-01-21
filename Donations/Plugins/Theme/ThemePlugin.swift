import Foundation

final class ThemePlugin: ApplicationService {
    private let theme: AppTheme

    init(theme: AppTheme = AppTheme()) {
        self.theme = theme
    }

    func start() {
        // Theme initialization
        ThemeManager.shared.setTheme(theme)
    }
}

final class ThemeManager {
    static let shared = ThemeManager()

    private var currentTheme: AppTheme = AppTheme()

    func setTheme(_ theme: AppTheme) {
        currentTheme = theme
    }

    func getTheme() -> AppTheme {
        currentTheme
    }
}
