import SwiftUI

struct StatisticsView: View {
    @StateObject private var viewModel = StatisticsViewModel()

    var body: some View {
        ZStack {
            Color(red: 0.97, green: 0.99, blue: 0.99).ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    StatisticsHeaderView()

                    // Main Content
                    VStack(spacing: 24) {
                        // Transparency Card
                        TransparencyCardView()

                        // Statistics Grid
                        StatisticsGridView(statistics: viewModel.statistics)

                        // Chart Section
                        ChartSectionView(chartData: viewModel.chartData)

                        // Completed Campaigns
                        CompletedCampaignsSection(campaigns: viewModel.completedCampaigns)

                        // Platform Features
                        PlatformFeaturesSection()

                        // Annual Reports
                        AnnualReportsSection(reports: viewModel.annualReports)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 24)
                }
                .padding(.bottom, 100)
            }

            // Bottom Navigation
            VStack {
                Spacer()
                BottomNavigationView(activeTab: .statistics)
            }
        }
    }
}

// MARK: - Header View
struct StatisticsHeaderView: View {
    var body: some View {
        HStack {
            Image(systemName: "bell")
                .font(.system(size: 20))
                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("منصة التبرعات")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Text("وزارة التنمية الاجتماعية")
                    .font(.system(size: 11, weight: .regular))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "heart.circle.fill")
                .font(.system(size: 28))
                .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white)
    }
}

// MARK: - Transparency Card
struct TransparencyCardView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 4) {
                        Image(systemName: "shield.checkmark.fill")
                            .font(.system(size: 12))
                        Text("شفافية 100%")
                            .font(.system(size: 11, weight: .semibold))
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color(red: 0.3, green: 0.3, blue: 0.8).opacity(0.2))
                    .foregroundColor(Color(red: 0.2, green: 0.4, blue: 0.8))
                    .cornerRadius(6)
                }

                Spacer()
            }

            VStack(spacing: 8) {
                Text("الشفافية والتقارير")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)

                Text("تقارير دورية ومحدثة عن جميع التبرعات والمصروفات لضمان أعلى معايير الشفافية")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.white.opacity(0.9))
                    .lineLimit(3)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(20)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.2, green: 0.4, blue: 0.8),
                    Color(red: 0.3, green: 0.5, blue: 0.9)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(16)
    }
}

// MARK: - Statistics Grid
struct StatisticsGridView: View {
    let statistics: [StatisticValue]

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                StatisticItemView(stat: statistics[safe: 0])
                StatisticItemView(stat: statistics[safe: 1])
            }

            HStack(spacing: 12) {
                StatisticItemView(stat: statistics[safe: 2])
                StatisticItemView(stat: statistics[safe: 3])
            }
        }
    }
}

struct StatisticItemView: View {
    let stat: StatisticValue?

    var body: some View {
        if let stat = stat {
            VStack(spacing: 12) {
                HStack {
                    Image(systemName: stat.icon)
                        .font(.system(size: 28))
                        .foregroundColor(Color(red: stat.iconColor.red, green: stat.iconColor.green, blue: stat.iconColor.blue))
                        .frame(width: 48, height: 48)
                        .background(
                            Color(red: stat.iconColor.red, green: stat.iconColor.green, blue: stat.iconColor.blue)
                                .opacity(0.1)
                        )
                        .cornerRadius(12)

                    Spacer()
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(stat.value)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                    Text(stat.label)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 4) {
                    if stat.percentageColor.green > 0.5 {
                        Image(systemName: "arrow.up.right")
                            .font(.system(size: 10, weight: .semibold))
                    } else {
                        Image(systemName: "arrow.down.left")
                            .font(.system(size: 10, weight: .semibold))
                    }

                    Text(stat.percentage)
                        .font(.system(size: 11, weight: .regular))
                }
                .foregroundColor(Color(red: stat.percentageColor.red, green: stat.percentageColor.green, blue: stat.percentageColor.blue))
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(12)
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        }
    }
}

// MARK: - Chart Section
struct ChartSectionView: View {
    let chartData: [ChartDataPoint]

    var body: some View {
        VStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text("الإيرادات والمصروفات")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Text("تقرير شهري مفصل (2026)")
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(.gray)
            }

            // Simple Bar Chart
            VStack(alignment: .trailing, spacing: 12) {
                HStack(spacing: 4) {
                    ForEach(chartData.prefix(9), id: \.month) { point in
                        VStack(spacing: 4) {
                            HStack(spacing: 2) {
                                VStack(spacing: 0) {
                                    RoundedRectangle(cornerRadius: 2)
                                        .fill(Color(red: 0, green: 0.667, blue: 0.667))
                                        .frame(height: CGFloat(point.value1 / 2))

                                    RoundedRectangle(cornerRadius: 2)
                                        .fill(Color(red: 0.2, green: 0.4, blue: 0.8))
                                        .frame(height: CGFloat(point.value2 / 2))
                                }
                                .frame(height: 150)
                            }

                            Text(point.month)
                                .font(.system(size: 8, weight: .regular))
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(.vertical, 20)
                .padding(.horizontal, 8)
                .background(Color.white)
                .cornerRadius(12)

                // Legend
                HStack(spacing: 16) {
                    HStack(spacing: 6) {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color(red: 0, green: 0.667, blue: 0.667))
                            .frame(width: 12, height: 12)

                        Text("التبرعات")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(.gray)
                    }

                    HStack(spacing: 6) {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color(red: 0.2, green: 0.4, blue: 0.8))
                            .frame(width: 12, height: 12)

                        Text("المصروفات")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(.gray)
                    }

                    Spacer()
                }
            }
            .padding(12)
            .background(Color(red: 0.97, green: 0.99, blue: 0.99))
            .cornerRadius(12)
        }
    }
}

// MARK: - Completed Campaigns Section
struct CompletedCampaignsSection: View {
    let campaigns: [CompletedCampaign]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("الحملات المكتملة")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Spacer()

                Text("عرض الكل")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
            }

            VStack(spacing: 12) {
                ForEach(campaigns, id: \.id) { campaign in
                    CompletedCampaignItemView(campaign: campaign)
                }
            }
        }
    }
}

struct CompletedCampaignItemView: View {
    let campaign: CompletedCampaign

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 14))
                        .foregroundColor(Color(red: 0.2, green: 0.8, blue: 0.2))

                    Text(campaign.status)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(Color(red: 0.2, green: 0.8, blue: 0.2))
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color(red: 0.2, green: 0.8, blue: 0.2).opacity(0.1))
                .cornerRadius(6)

                Spacer()

                Text(campaign.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))
            }

            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("المبلغ المجموع")
                        .font(.system(size: 11, weight: .regular))
                        .foregroundColor(.gray)

                    Text("د.ا \(Int(campaign.collectedAmount))")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                }

                ProgressView(value: campaign.collectedAmount / campaign.targetAmount)
                    .tint(Color(red: 0, green: 0.667, blue: 0.667))

                VStack(alignment: .trailing, spacing: 4) {
                    Text("المبلغ المستهدف")
                        .font(.system(size: 11, weight: .regular))
                        .foregroundColor(.gray)

                    Text("د.ا \(Int(campaign.targetAmount))")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))
                }
            }

            HStack(spacing: 8) {
                Image(systemName: "arrow.down.doc.fill")
                    .font(.system(size: 12))
                    .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))

                Text("تحميل التقرير")
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))

                Spacer()

                Text("\(campaign.participantsCount) مستفيد")
                    .font(.system(size: 11, weight: .regular))
                    .foregroundColor(.gray)
            }
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Platform Features
struct PlatformFeaturesSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("مميزات المنصة")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

            HStack(spacing: 12) {
                FeatureItemView(icon: "doc.badge.checkmark", label: "معايير عالية", color: Color(red: 0.2, green: 0.4, blue: 0.8))
                FeatureItemView(icon: "chart.bar.doc.horizontal", label: "تقارير دورية", color: Color(red: 0.2, green: 0.8, blue: 0.2))
            }
        }
    }
}

struct FeatureItemView: View {
    let icon: String
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)

            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Annual Reports Section
struct AnnualReportsSection: View {
    let reports: [AnnualReport]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("التقارير السنوية")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

            VStack(spacing: 8) {
                ForEach(reports, id: \.id) { report in
                    AnnualReportItemView(report: report)
                }
            }
        }
    }
}

struct AnnualReportItemView: View {
    let report: AnnualReport

    var body: some View {
        HStack(spacing: 12) {
            Button(action: {}) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("التقرير السنوي \(report.year)")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Text("\(report.fileFormat) · \(report.fileSize)")
                    .font(.system(size: 11, weight: .regular))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "doc.fill")
                .font(.system(size: 20))
                .foregroundColor(Color(red: 1, green: 0.4, blue: 0.2))
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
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

// MARK: - Array safe extension
extension Array {
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

#Preview {
    StatisticsView()
}
