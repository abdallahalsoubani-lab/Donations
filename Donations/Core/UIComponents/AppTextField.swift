import SwiftUI

struct AppTextField: View {
    @State private var isFocused = false

    let placeholder: String
    @Binding var text: String
    var icon: String? = nil
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default
    var error: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                if let icon = icon {
                    Image(systemName: icon)
                        .foregroundColor(isFocused ? Color(red: 0, green: 0.667, blue: 0.667) : .gray)
                }

                if isSecure {
                    SecureField(placeholder, text: $text)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(keyboardType)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
            }
            .padding(12)
            .background(Color(red: 0.97, green: 0.99, blue: 0.99))
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(
                        isFocused
                            ? Color(red: 0, green: 0.667, blue: 0.667)
                            : (error != nil ? Color.red : Color.clear),
                        lineWidth: 1.5
                    )
            )

            if let error = error {
                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        AppTextField(placeholder: "Email", text: .constant(""))
        AppTextField(placeholder: "Password", text: .constant(""), icon: "lock", isSecure: true)
        AppTextField(placeholder: "Error", text: .constant(""), error: "This field is required")
    }
    .padding()
}
