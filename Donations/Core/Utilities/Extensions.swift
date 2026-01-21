import Foundation
import SwiftUI

// MARK: - View Extensions
extension View {
    func withEnvironment() -> some View {
        self.environment(\.locale, Locale(identifier: "ar"))
    }
}

// MARK: - Double Extensions
extension Double {
    func formattedCurrency() -> String {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "ar_SA")
        formatter.numberStyle = .currency
        formatter.currencyCode = "JOD"
        return formatter.string(from: NSNumber(value: self)) ?? ""
    }

    func formattedNumber() -> String {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "ar_SA")
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: self)) ?? ""
    }
}

// MARK: - String Extensions
extension String {
    var isValidEmail: Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: self)
    }

    var isValidPhone: Bool {
        let phoneRegex = "^[0-9]{10,}$"
        return NSPredicate(format: "SELF MATCHES %@", phoneRegex).evaluate(with: self)
    }
}

// MARK: - UIApplication Extensions
extension UIApplication {
    var rootViewController: UIViewController? {
        connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.windows.first }
            .first?
            .rootViewController
    }
}
