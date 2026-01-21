import IQKeyboardManagerSwift

final class KeyboardPlugin: ApplicationService {
    func start() {
        configureKeyboardManager()
    }

    private func configureKeyboardManager() {
        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.shouldResignOnTouchOutside = true
        IQKeyboardManager.shared.enableAutoToolbar = true
    }
}
