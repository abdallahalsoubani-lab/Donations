import SwiftUI

struct ProfileView: View {
    var body: some View {
        ZStack {
            Color(red: 0.97, green: 0.99, blue: 0.99).ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    ProfileHeaderView()

                    // Empty State
                    VStack(spacing: 16) {
                        Image(systemName: "person.crop.circle.badge.questionmark")
                            .font(.system(size: 64))
                            .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667).opacity(0.3))

                        VStack(spacing: 8) {
                            Text("صفحة الملف الشخصي")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                            Text("قريباً سيتم تفعيل صفحة الملف الشخصي")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(40)
                }
                .padding(.bottom, 100)
            }

            // Bottom Navigation
            VStack {
                Spacer()
                BottomNavigationView(activeTab: .account)
            }
        }
    }
}

// MARK: - Header View
struct ProfileHeaderView: View {
    var body: some View {
        HStack {
            Image(systemName: "bell")
                .font(.system(size: 20))
                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

            Spacer()

            HStack(spacing: 8) {
                Image(systemName: "heart.fill")
                    .font(.system(size: 16))
                    .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))

                Text("منصة التبرعات")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
            }

            Spacer()

            Image(systemName: "line.3.horizontal")
                .font(.system(size: 20))
                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white)
    }
}

// MARK: - Bottom Navigation
private struct BottomNavigationView: View {
    enum Tab {
        case home
        case statistics
        case campaigns
        case account
    }

    let activeTab: Tab

    var body: some View {
        HStack(spacing: 0) {
            NavigationTabItem(icon: "person.fill", label: "حسابي", isActive: activeTab == .account)
            NavigationTabItem(icon: "chart.bar.fill", label: "الإحصائية", isActive: activeTab == .statistics)
            NavigationTabItem(icon: "heart.fill", label: "الحملات", isActive: activeTab == .campaigns)
            NavigationTabItem(icon: "house.fill", label: "الرئيسية", isActive: activeTab == .home)
        }
        .padding(.vertical, 12)
        .background(Color.white)
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: -2)
    }
}

private struct NavigationTabItem: View {
    let icon: String
    let label: String
    let isActive: Bool

    var body: some View {
        Button(action: {
            if !isActive {
                let route: String
                switch label {
                case "حسابي":
                    route = "/account"
                case "الإحصائية":
                    route = "/statistics"
                case "الحملات":
                    route = "/campaigns"
                case "الرئيسية":
                    route = "/home"
                default:
                    return
                }
                Router.shared.navigate(to: route)
            }
        }) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(isActive ? Color(red: 0, green: 0.667, blue: 0.667) : .gray)

                Text(label)
                    .font(.system(size: 10, weight: .regular))
                    .foregroundColor(isActive ? Color(red: 0, green: 0.667, blue: 0.667) : .gray)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    ProfileView()
}
