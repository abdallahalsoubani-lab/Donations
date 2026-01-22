import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @Environment(\.locale) var locale

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.96, green: 0.98, blue: 0.99),
                    Color(red: 0.98, green: 0.99, blue: 1.0)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    HomeHeaderView()

                    // Main Content
                    VStack(spacing: 28) {
                        // Subtitle Badge with enhanced design
                        HStack(spacing: 8) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 14))
                                .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                            Text("منصة موثوقة ومرخصة")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(red: 0, green: 0.667, blue: 0.667).opacity(0.15),
                                    Color(red: 0, green: 0.667, blue: 0.667).opacity(0.08)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(25)
                        .shadow(color: Color(red: 0, green: 0.667, blue: 0.667).opacity(0.2), radius: 8, x: 0, y: 4)
                        .frame(maxWidth: .infinity, alignment: .center)

                        // Main Heading with gradient
                        VStack(spacing: 12) {
                            Text("معاً نصنع")
                                .font(.system(size: 32, weight: .black))
                                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                            Text("الفرق في حياة الناس")
                                .font(.system(size: 32, weight: .black))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 0, green: 0.667, blue: 0.667),
                                            Color(red: 0.2, green: 0.8, blue: 0.8)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        }
                        .frame(maxWidth: .infinity, alignment: .center)

                        // Description with better styling
                        Text("انضم إلى آلاف المتبرعين في دعم الحملات الموثوقة والمرخصة رسمياً")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.5))
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)
                            .padding(.horizontal, 8)

                        // Enhanced CTA Button
                        Button(action: {
                            Router.shared.navigate(to: "/campaigns")
                        }) {
                            HStack(spacing: 12) {
                                Text("استكشف الحملات")
                                    .font(.system(size: 17, weight: .bold))
                                Image(systemName: "arrow.left")
                                    .font(.system(size: 16, weight: .bold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0, green: 0.667, blue: 0.667),
                                        Color(red: 0.2, green: 0.8, blue: 0.8)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(16)
                            .shadow(color: Color(red: 0, green: 0.667, blue: 0.667).opacity(0.4), radius: 12, x: 0, y: 6)
                        }
                        .padding(.top, 8)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 36)

                    // Stats with enhanced design
                    StatsSection()
                        .padding(.horizontal, 20)
                        .padding(.vertical, 24)

                    // Badges
                    BadgesSection()
                        .padding(.horizontal, 20)
                        .padding(.vertical, 24)

                    // How It Works
                    HowItWorksSection()
                        .padding(.horizontal, 20)
                        .padding(.vertical, 24)

                    // Trust Section
                    TrustSection()
                        .padding(.horizontal, 20)
                        .padding(.vertical, 24)

                    // Campaigns
                    CampaignsSection(viewModel: viewModel)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 24)
                }
                .padding(.bottom, 100)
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
private struct HomeHeaderView: View {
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
private struct StatsSection: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                EnhancedStatCard(icon: "heart.fill", value: "24", label: "حملة نشطة", 
                               colors: [Color(red: 0, green: 0.667, blue: 0.667), Color(red: 0.2, green: 0.8, blue: 0.8)])
                EnhancedStatCard(icon: "person.fill", value: "1,247", label: "مشروع نشط", 
                               colors: [Color(red: 0.2, green: 0.4, blue: 0.8), Color(red: 0.3, green: 0.5, blue: 0.9)])
            }

            HStack(spacing: 16) {
                EnhancedStatCard(icon: "dollarsign.circle.fill", value: "1.2M", label: "دينار مجموع", 
                               colors: [Color(red: 0.8, green: 0.4, blue: 0.8), Color(red: 0.9, green: 0.5, blue: 0.9)])
                EnhancedStatCard(icon: "checkmark.circle.fill", value: "3,421", label: "أسرة مستفيدة", 
                               colors: [Color(red: 0.8, green: 0.6, blue: 0.2), Color(red: 0.9, green: 0.7, blue: 0.3)])
            }
        }
    }
}

private struct EnhancedStatCard: View {
    let icon: String
    let value: String
    let label: String
    let colors: [Color]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(
                        LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.system(size: 28, weight: .black))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))
                
                Text(label)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.6))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white)
                .shadow(color: colors[0].opacity(0.15), radius: 15, x: 0, y: 8)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(colors: [colors[0].opacity(0.3), colors[1].opacity(0.1)], 
                                 startPoint: .topLeading, endPoint: .bottomTrailing),
                    lineWidth: 1
                )
        )
    }
}

// MARK: - Badges Section
private struct BadgesSection: View {
    var body: some View {
        HStack(spacing: 14) {
            EnhancedBadgeItem(icon: "checkmark.seal.fill", label: "موثوق", 
                            colors: [Color(red: 0, green: 0.667, blue: 0.667), Color(red: 0.2, green: 0.8, blue: 0.8)])
            EnhancedBadgeItem(icon: "doc.text.fill", label: "شفافية", 
                            colors: [Color(red: 0.2, green: 0.4, blue: 0.8), Color(red: 0.3, green: 0.5, blue: 0.9)])
            EnhancedBadgeItem(icon: "lock.shield.fill", label: "آمن 100%", 
                            colors: [Color(red: 0.2, green: 0.8, blue: 0.2), Color(red: 0.3, green: 0.9, blue: 0.3)])
        }
    }
}

private struct EnhancedBadgeItem: View {
    let icon: String
    let label: String
    let colors: [Color]

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(colors: colors.map { $0.opacity(0.15) }, 
                                     startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .frame(width: 56, height: 56)
                
                Image(systemName: icon)
                    .font(.system(size: 26, weight: .bold))
                    .foregroundStyle(
                        LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
            }

            Text(label)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white)
                .shadow(color: colors[0].opacity(0.15), radius: 12, x: 0, y: 6)
        )
    }
}

// MARK: - How It Works Section
private struct HowItWorksSection: View {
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

private struct StepItem: View {
    let number: Int
    let title: String
    let description: String

    var gradientColors: [[Color]] = [
        [Color(red: 0, green: 0.667, blue: 0.667), Color(red: 0.2, green: 0.8, blue: 0.8)],
        [Color(red: 0.2, green: 0.4, blue: 0.8), Color(red: 0.3, green: 0.5, blue: 0.9)],
        [Color(red: 0.8, green: 0.4, blue: 0.8), Color(red: 0.9, green: 0.5, blue: 0.9)]
    ]

    var body: some View {
        HStack(spacing: 18) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: gradientColors[number - 1],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 48, height: 48)
                    .shadow(color: gradientColors[number - 1][0].opacity(0.4), radius: 8, x: 0, y: 4)
                
                Text("\(number)")
                    .font(.system(size: 20, weight: .black))
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Text(description)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.6))
                    .lineSpacing(2)
            }

            Spacer()
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
        )
    }
}

// MARK: - Trust Section
private struct TrustSection: View {
    var body: some View {
        VStack(spacing: 20) {
            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 80, height: 80)
                    
                    Image(systemName: "shield.checkered")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                }

                VStack(spacing: 10) {
                    Text("نضمن وصول تبرعك")
                        .font(.system(size: 20, weight: .black))
                        .foregroundColor(.white)

                    Text("جميع الحملات مرخصة وموثقة ومراقبة من وزارة التنمية الاجتماعية")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white.opacity(0.95))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .padding(.horizontal, 8)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 32)
            .padding(.horizontal, 24)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0, green: 0.667, blue: 0.667),
                        Color(red: 0.2, green: 0.8, blue: 0.8)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(20)
            .shadow(color: Color(red: 0, green: 0.667, blue: 0.667).opacity(0.3), radius: 15, x: 0, y: 8)

            Button(action: {
                Router.shared.navigate(to: "/statistics")
            }) {
                HStack(spacing: 10) {
                    Image(systemName: "chart.bar.doc.horizontal")
                        .font(.system(size: 16, weight: .bold))
                    Text("اطلع على التقارير")
                        .font(.system(size: 16, weight: .bold))
                }
                .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.white)
                .cornerRadius(14)
                .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 5)
            }
        }
    }
}

// MARK: - Campaigns Section
private struct CampaignsSection: View {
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

private struct CampaignCardView: View {
    let campaign: Campaign
    
    var categoryGradient: [Color] {
        switch campaign.category {
        case "ملابس": return [Color(red: 0.8, green: 0.6, blue: 0.2), Color(red: 0.9, green: 0.7, blue: 0.3)]
        case "صحة": return [Color(red: 0.2, green: 0.4, blue: 0.8), Color(red: 0.3, green: 0.5, blue: 0.9)]
        default: return [Color(red: 0.8, green: 0.2, blue: 0.8), Color(red: 0.9, green: 0.3, blue: 0.9)]
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .topLeading) {
                LinearGradient(
                    colors: categoryGradient,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                VStack(alignment: .leading) {
                    HStack {
                        if campaign.isFeatured {
                            HStack(spacing: 6) {
                                Image(systemName: "star.fill")
                                    .font(.system(size: 11))
                                Text("مميزة")
                                    .font(.system(size: 12, weight: .bold))
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.25))
                            .cornerRadius(20)
                        }

                        Spacer()

                        HStack(spacing: 6) {
                            Image(systemName: "tag.fill")
                                .font(.system(size: 10))
                            Text(campaign.category)
                                .font(.system(size: 12, weight: .semibold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.25))
                        .cornerRadius(20)
                    }

                    Spacer()

                    VStack(alignment: .leading, spacing: 10) {
                        Text(campaign.title)
                            .font(.system(size: 20, weight: .black))
                            .foregroundColor(.white)

                        Text(campaign.organization)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.white.opacity(0.95))
                    }
                }
                .padding(20)
            }
            .frame(height: 200)

            VStack(spacing: 16) {
                Text(campaign.description)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.5))
                    .lineLimit(2)
                    .lineSpacing(3)
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 4) {
                            Text("\(Int(campaign.collected))")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))
                            Text("د.أ")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.gray.opacity(0.15))
                                .frame(height: 8)
                            
                            RoundedRectangle(cornerRadius: 6)
                                .fill(
                                    LinearGradient(
                                        colors: categoryGradient,
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: UIScreen.main.bounds.width * 0.35 * CGFloat(campaign.progress), height: 8)
                        }
                        .frame(width: UIScreen.main.bounds.width * 0.35)
                    }

                    Spacer()

                    VStack(spacing: 6) {
                        HStack(spacing: 6) {
                            Image(systemName: "person.2.fill")
                                .font(.system(size: 14))
                            Text("\(campaign.participants)")
                                .font(.system(size: 16, weight: .bold))
                        }
                        .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                        Text("مشارك")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.gray.opacity(0.08))
                    .cornerRadius(12)
                }

                Button(action: {}) {
                    HStack(spacing: 10) {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 14))
                        Text("تبرع الآن")
                            .font(.system(size: 16, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        LinearGradient(
                            colors: categoryGradient,
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
                    .shadow(color: categoryGradient[0].opacity(0.3), radius: 8, x: 0, y: 4)
                }
            }
            .padding(20)
            .background(Color.white)
        }
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.12), radius: 20, x: 0, y: 10)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.gray.opacity(0.1), lineWidth: 1)
        )
    }
}

// MARK: - Bottom Navigation
private struct BottomNavigationView: View {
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

private struct NavigationTab: View {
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
