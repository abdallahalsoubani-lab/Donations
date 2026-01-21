import UIKit

final class SecurityPlugin: ApplicationService {
    private let window: UIWindow?
    private let isRelease: Bool

    init(window: UIWindow?, isRelease: Bool = false) {
        self.window = window
        self.isRelease = isRelease
    }

    func start() {
        // Configure security settings
        configureSecurityFlags()
    }

    private func configureSecurityFlags() {
        // Disable screenshots in release builds
        if isRelease {
            window?.isSecureTextEntry = true
        }
    }
}
