import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @Environment(\.locale) var locale

    var body: some View {
        ZStack {
            Color(red: 0.97, green: 0.99, blue: 0.99).ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    HomeHeaderView()

                    // Main Content
                    VStack(spacing: 24) {
                        // Subtitle Badge
                        HStack {
                            Image(systemName: "star.fill")
                                .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                            Text("منصة موثوقة ومرخصة")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color(red: 0, green: 0.667, blue: 0.667).opacity(0.1))
                        .cornerRadius(20)
                        .frame(maxWidth: .infinity, alignment: .center)

                        // Main Heading
                        VStack(spacing: 8) {
                            Text("معاً نصنع")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                            Text("الفرق في حياة الناس")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                        }
                        .frame(maxWidth: .infinity, alignment: .center)

                        // Description
                        Text("انضم إلى آلاف المشرعين في دعم الحملات الموثوقة والمرخصة رسمياً")
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)

                        // CTA Button
                        AppButton(title: "استكشف الحملات", action: {
                            Router.shared.navigate(to: "/campaigns")
                        })
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 32)

                    // Stats
                    StatsSection()
                        .padding(.horizontal, 16)
                        .padding(.vertical, 24)

                    // Badges
                    BadgesSection()
                        .padding(.horizontal, 16)
                        .padding(.vertical, 24)

                    // How It Works
                    HowItWorksSection()
                        .padding(.horizontal, 16)
                        .padding(.vertical, 24)

                    // Trust Section
                    TrustSection()
                        .padding(.horizontal, 16)
                        .padding(.vertical, 24)

                    // Campaigns
                    CampaignsSection(viewModel: viewModel)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 24)
                }
                .padding(.bottom, 32)
            }

            // Bottom Navigation
            VStack {
                Spacer()
                BottomNavigationView()
            }
        }
    }
}

// MARK: - Header View
struct HomeHeaderView: View {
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

// MARK: - Stats Section
struct StatsSection: View {
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                StatCard(icon: "heart.fill", value: "24", label: "حملة نشطة", iconColor: Color(red: 0, green: 0.667, blue: 0.667))
                StatCard(icon: "person.fill", value: "1,247", label: "مشروع نشط", iconColor: Color(red: 0.2, green: 0.8, blue: 0.8))
            }

            HStack(spacing: 12) {
                StatCard(icon: "clock.fill", value: "1.2M", label: "دينار مجموع", iconColor: Color(red: 0.8, green: 0.4, blue: 0.8))
                StatCard(icon: "checkmark.circle.fill", value: "3,421", label: "أسرة مستفيدة", iconColor: Color(red: 0.8, green: 0.6, blue: 0.2))
            }
        }
    }
}

// MARK: - Badges Section
struct BadgesSection: View {
    var body: some View {
        HStack(spacing: 12) {
            BadgeItem(icon: "checkmark.circle.fill", label: "موثوق", color: Color(red: 0, green: 0.667, blue: 0.667))
            BadgeItem(icon: "list.clipboard.fill", label: "نشافة", color: Color(red: 0.2, green: 0.8, blue: 0.8))
            BadgeItem(icon: "lock.shield.fill", label: "آمن 100%", color: Color(red: 0.2, green: 0.8, blue: 0.2))
        }
    }
}

struct BadgeItem: View {
    let icon: String
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(color)

            Text(label)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity)
        .padding(12)
        .background(color.opacity(0.1))
        .cornerRadius(12)
    }
}

// MARK: - How It Works Section
struct HowItWorksSection: View {
    var body: some View {
        VStack(spacing: 16) {
            VStack(spacing: 4) {
                Text("كيف تعمل المنصة")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Text("عملية بسيطة في ثلاث خطوات")
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .center)

            VStack(spacing: 12) {
                StepItem(number: 1, title: "اختر حملة", description: "تصفح الحملات المرخصة واختر ما يناسبك")
                StepItem(number: 2, title: "حدد المبلغ", description: "اختر قيمة الشيك المناسبة لك")
                StepItem(number: 3, title: "تبرع بأمان", description: "أكمل العملية بطريقة آمنة واصل على إيصال فوري")
            }
        }
    }
}

struct StepItem: View {
    let number: Int
    let title: String
    let description: String

    var colors: [Color] = [
        Color(red: 0, green: 0.667, blue: 0.667),
        Color(red: 0.2, green: 0.4, blue: 0.8),
        Color(red: 0.8, green: 0.4, blue: 0.8)
    ]

    var body: some View {
        HStack(spacing: 16) {
            Text("\(number)")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 32, height: 32)
                .background(colors[number - 1])
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Text(description)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Trust Section
struct TrustSection: View {
    var body: some View {
        VStack(spacing: 16) {
            VStack(spacing: 12) {
                Image(systemName: "shield.checkerboard")
                    .font(.system(size: 40))
                    .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                    .frame(width: 60, height: 60)
                    .background(Color(red: 0, green: 0.667, blue: 0.667).opacity(0.1))
                    .cornerRadius(12)

                VStack(spacing: 8) {
                    Text("تضمن وصول تبرعك")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                    Text("جميع الحملات المرخصة وموثقة ومراقبة من وزارة التنمية")
                        .font(.system(size: 13, weight: .regular))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
            }
            .padding(20)
            .background(Color(red: 0, green: 0.667, blue: 0.667))
            .cornerRadius(16)

            AppButton(title: "اطلع على التقارير", action: {}, style: .primary)
        }
    }
}

// MARK: - Campaigns Section
struct CampaignsSection: View {
    let viewModel: HomeViewModel

    var body: some View {
        VStack(spacing: 16) {
            VStack(spacing: 12) {
                ForEach(viewModel.campaigns) { campaign in
                    CampaignCardView(campaign: campaign)
                }
            }
        }
    }
}

struct CampaignCardView: View {
    let campaign: Campaign

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Color(red: 0.8, green: 0.2, blue: 0.8)

                VStack(alignment: .leading) {
                    HStack {
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                            Text("مميزة")
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color(red: 1, green: 0.6, blue: 0.2))
                        .foregroundColor(.white)
                        .font(.system(size: 11, weight: .semibold))
                        .cornerRadius(4)

                        Spacer()

                        Text(campaign.category)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.2))
                            .foregroundColor(.white)
                            .font(.system(size: 12, weight: .semibold))
                            .cornerRadius(4)
                    }

                    Spacer()

                    VStack(alignment: .leading, spacing: 8) {
                        Text(campaign.title)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)

                        Text(campaign.organization)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
                .padding(16)
            }
            .frame(height: 180)

            VStack(spacing: 12) {
                HStack {
                    Text(campaign.description)
                        .font(.system(size: 13, weight: .regular))
                        .foregroundColor(.gray)
                        .lineLimit(2)

                    Spacer()
                }

                HStack(spacing: 8) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("من")
                            Text("\(Int(campaign.collected))")
                                .font(.system(size: 13, weight: .bold))
                            Text("د.ا")
                        }
                        .font(.system(size: 12))
                        .foregroundColor(.gray)

                        ProgressView(value: campaign.progress)
                            .tint(Color(red: 0.8, green: 0.2, blue: 0.8))
                    }

                    VStack(alignment: .trailing, spacing: 4) {
                        Text("\(campaign.participants)")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                        Text("مشارك")
                            .font(.system(size: 11, weight: .regular))
                            .foregroundColor(.gray)
                    }
                }

                AppButton(title: "تبرع الآن", action: {}, style: .secondary)
            }
            .padding(16)
            .background(Color.white)
        }
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Bottom Navigation
struct BottomNavigationView: View {
    var body: some View {
        HStack(spacing: 0) {
            NavigationTab(icon: "person.fill", label: "حسابي", route: "/account")
            NavigationTab(icon: "chart.bar.fill", label: "الإحصائية", route: "/statistics")
            NavigationTab(icon: "heart.fill", label: "الحملات", route: "/campaigns")
            NavigationTab(icon: "house.fill", label: "الرئيسية", isActive: true, route: "/home")
        }
        .padding(.vertical, 12)
        .background(Color.white)
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: -2)
    }
}

struct NavigationTab: View {
    let icon: String
    let label: String
    var isActive: Bool = false
    let route: String

    var body: some View {
        Button(action: {
            if !isActive {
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
    HomeView()
}
