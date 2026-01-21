import SwiftUI

struct AppGuideView: View {
    @State private var selectedLanguage = "ar"

    var body: some View {
        ZStack {
            Color(red: 0.97, green: 0.99, blue: 0.99).ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        Text("App Guide")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                        Text("Component Preview & Documentation")
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 24)

                    // Language Switcher
                    Picker("Language", selection: $selectedLanguage) {
                        Text("العربية").tag("ar")
                        Text("English").tag("en")
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 16)

                    // Components Section
                    GroupBox(label: Label("Buttons", systemImage: "square.and.pencil")) {
                        VStack(spacing: 12) {
                            AppButton(title: "Primary Button", action: {})
                            AppButton(title: "Secondary Button", action: {}, style: .secondary)
                            AppButton(title: "Outline Button", action: {}, style: .outline)
                            AppButton(title: "Loading Button", action: {}, isLoading: true)
                            AppButton(title: "Disabled Button", action: {}, isEnabled: false)
                        }
                    }
                    .padding(.horizontal, 16)

                    // TextFields Section
                    GroupBox(label: Label("Text Fields", systemImage: "textformat")) {
                        VStack(spacing: 12) {
                            AppTextField(placeholder: "Normal Input", text: .constant(""))
                            AppTextField(placeholder: "With Icon", text: .constant(""), icon: "envelope")
                            AppTextField(placeholder: "Password", text: .constant(""), icon: "lock", isSecure: true)
                            AppTextField(placeholder: "With Error", text: .constant(""), error: "This field is required")
                        }
                    }
                    .padding(.horizontal, 16)

                    // Stats Cards Section
                    GroupBox(label: Label("Stat Cards", systemImage: "chart.bar")) {
                        VStack(spacing: 12) {
                            HStack(spacing: 12) {
                                StatCard(icon: "heart.fill", value: "24", label: "حملة نشطة", iconColor: Color(red: 0, green: 0.667, blue: 0.667))
                                StatCard(icon: "person.fill", value: "1,247", label: "مشروع", iconColor: Color(red: 0.2, green: 0.8, blue: 0.8))
                            }
                        }
                    }
                    .padding(.horizontal, 16)

                    // Theme Colors
                    GroupBox(label: Label("Theme Colors", systemImage: "paintpalette")) {
                        VStack(spacing: 12) {
                            HStack(spacing: 12) {
                                ColorBox(label: "Primary", color: Color(red: 0, green: 0.667, blue: 0.667))
                                ColorBox(label: "Secondary", color: Color(red: 0.8, green: 0.2, blue: 0.8))
                            }

                            HStack(spacing: 12) {
                                ColorBox(label: "Accent", color: Color(red: 0.2, green: 0.8, blue: 0.8))
                                ColorBox(label: "Error", color: .red)
                            }
                        }
                    }
                    .padding(.horizontal, 16)

                    // Typography
                    GroupBox(label: Label("Typography", systemImage: "textformat.size")) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Headline (28)")
                                .font(.system(size: 28, weight: .bold))

                            Text("Title (20)")
                                .font(.system(size: 20, weight: .semibold))

                            Text("Body (16)")
                                .font(.system(size: 16, weight: .regular))

                            Text("Caption (12)")
                                .font(.system(size: 12, weight: .regular))
                        }
                    }
                    .padding(.horizontal, 16)

                    // Spacing Reference
                    GroupBox(label: Label("Spacing", systemImage: "square.grid.2x2")) {
                        VStack(spacing: 12) {
                            HStack {
                                Text("4pt").font(.caption)
                                Spacer()
                                Rectangle().fill(Color(red: 0, green: 0.667, blue: 0.667)).frame(height: 4)
                            }

                            HStack {
                                Text("8pt").font(.caption)
                                Spacer()
                                Rectangle().fill(Color(red: 0, green: 0.667, blue: 0.667)).frame(height: 8)
                            }

                            HStack {
                                Text("16pt").font(.caption)
                                Spacer()
                                Rectangle().fill(Color(red: 0, green: 0.667, blue: 0.667)).frame(height: 16)
                            }
                        }
                    }
                    .padding(.horizontal, 16)

                    // Router Demo
                    GroupBox(label: Label("Router Demo", systemImage: "arrow.up.right")) {
                        VStack(spacing: 8) {
                            AppButton(title: "Navigate to /app-guide", action: {
                                Router.shared.navigate(to: "/app-guide")
                            }, style: .primary)
                        }
                    }
                    .padding(.horizontal, 16)
                }
                .padding(.vertical, 24)
            }
        }
    }
}

struct ColorBox: View {
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            color
                .frame(height: 60)
                .cornerRadius(8)

            Text(label)
                .font(.caption)
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    AppGuideView()
}
