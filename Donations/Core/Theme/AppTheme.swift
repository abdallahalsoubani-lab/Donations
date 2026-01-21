import SwiftUI

struct AppTheme {
    // MARK: - Colors
    let primary = Color(red: 0, green: 0.667, blue: 0.667) // Teal
    let secondary = Color(red: 0.8, green: 0.2, blue: 0.8) // Purple
    let accent = Color(red: 0.2, green: 0.8, blue: 0.8) // Light Teal
    let background = Color(red: 0.97, green: 0.99, blue: 0.99) // Light Gray
    let surface = Color.white
    let error = Color.red
    let success = Color.green
    let warning = Color.orange

    // MARK: - Text Colors
    let textPrimary = Color(red: 0, green: 0.2, blue: 0.4) // Dark Blue
    let textSecondary = Color.gray
    let textHint = Color.gray.opacity(0.6)

    // MARK: - Typography
    let headlineFont = Font.system(size: 28, weight: .bold)
    let titleFont = Font.system(size: 20, weight: .semibold)
    let bodyFont = Font.system(size: 16, weight: .regular)
    let captionFont = Font.system(size: 12, weight: .regular)

    // MARK: - Spacing
    let spacing4 = CGFloat(4)
    let spacing8 = CGFloat(8)
    let spacing12 = CGFloat(12)
    let spacing16 = CGFloat(16)
    let spacing20 = CGFloat(20)
    let spacing24 = CGFloat(24)
    let spacing32 = CGFloat(32)

    // MARK: - Corner Radius
    let cornerRadiusSmall = CGFloat(8)
    let cornerRadiusMedium = CGFloat(12)
    let cornerRadiusLarge = CGFloat(16)
    let cornerRadiusXL = CGFloat(24)

    // MARK: - Shadows
    let shadowSmall = Shadow(color: .black.opacity(0.1), radius: 4, offset: CGSize(width: 0, height: 2))
    let shadowMedium = Shadow(color: .black.opacity(0.15), radius: 8, offset: CGSize(width: 0, height: 4))

    struct Shadow {
        let color: Color
        let radius: CGFloat
        let offset: CGSize
    }
}
