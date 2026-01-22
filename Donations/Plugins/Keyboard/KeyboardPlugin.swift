import IQKeyboardManagerSwift

final class KeyboardPlugin: ApplicationService {
    func start() {
        configureKeyboardManager()
    }

    private func configureKeyboardManager() {
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.resignOnTouchOutside = true
        IQKeyboardManager.shared.enableAutoToolbar = true
    }
}
