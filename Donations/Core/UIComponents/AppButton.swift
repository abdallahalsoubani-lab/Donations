import SwiftUI

struct AppButton: View {
    let title: String
    let action: () -> Void
    var style: ButtonStyle = .primary
    var isLoading: Bool = false
    var isEnabled: Bool = true

    enum ButtonStyle {
        case primary
        case secondary
        case outline
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                }
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(foregroundColor)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(backgroundColor)
            .cornerRadius(12)
        }
        .disabled(isLoading || !isEnabled)
        .opacity(isEnabled ? 1 : 0.6)
    }

    private var backgroundColor: Color {
        switch style {
        case .primary:
            return Color(red: 0, green: 0.667, blue: 0.667)
        case .secondary:
            return Color(red: 0.8, green: 0.2, blue: 0.8)
        case .outline:
            return Color.clear
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary, .secondary:
            return .white
        case .outline:
            return Color(red: 0, green: 0.667, blue: 0.667)
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        AppButton(title: "Primary Button", action: {})
        AppButton(title: "Secondary Button", action: {}, style: .secondary)
        AppButton(title: "Outline Button", action: {}, style: .outline)
        AppButton(title: "Loading", action: {}, isLoading: true)
        AppButton(title: "Disabled", action: {}, isEnabled: false)
    }
    .padding()
}
