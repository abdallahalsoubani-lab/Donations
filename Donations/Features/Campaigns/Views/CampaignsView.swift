import SwiftUI

struct CampaignsView: View {
    @StateObject private var viewModel = CampaignsViewModel()
    @State private var isSearching = false

    var body: some View {
        ZStack {
            Color(red: 0.97, green: 0.99, blue: 0.99).ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    CampaignsHeaderView()

                    // Search Bar
                    SearchBarView(text: $viewModel.filterState.searchText, onSearch: {
                        viewModel.updateSearch(viewModel.filterState.searchText)
                    })
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)

                    // Filter Tabs
                    FilterTabsView(
                        selectedCategory: $viewModel.filterState.selectedCategory,
                        onCategoryChanged: viewModel.updateCategory
                    )
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                    // Results Count
                    HStack {
                        Text("عرض \(viewModel.filteredCampaigns.count) حملة")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.gray)

                        Spacer()

                        // Sort Menu
                        Menu {
                            Button(action: { viewModel.updateSort(.recent) }) {
                                HStack {
                                    Text("الأحدث")
                                    if viewModel.filterState.sortBy == .recent {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }

                            Button(action: { viewModel.updateSort(.mostFunded) }) {
                                HStack {
                                    Text("الأكثر تمويلاً")
                                    if viewModel.filterState.sortBy == .mostFunded {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }

                            Button(action: { viewModel.updateSort(.endingSoon) }) {
                                HStack {
                                    Text("المنتهية قريباً")
                                    if viewModel.filterState.sortBy == .endingSoon {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "arrow.up.arrow.down")
                                Text("ترتيب")
                            }
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667))
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                    // Campaigns List
                    if viewModel.isLoading {
                        LoadingView()
                            .frame(height: 200)
                    } else if viewModel.filteredCampaigns.isEmpty {
                        EmptyStateView()
                            .frame(height: 300)
                    } else {
                        VStack(spacing: 12) {
                            ForEach(viewModel.filteredCampaigns) { campaign in
                                CampaignCardView(campaign: campaign)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
                .padding(.bottom, 100)
            }

            // Bottom Navigation
            VStack {
                Spacer()
                BottomNavigationView(activeTab: .campaigns)
            }
        }
    }
}

// MARK: - Header View
struct CampaignsHeaderView: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("جميع الحملات النشطة")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)

            Text("اختر الحملة التي تناسبك وساهم في صنع الفرق")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(.white.opacity(0.9))
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(16)
        .background(Color(red: 0, green: 0.667, blue: 0.667))
    }
}

// MARK: - Search Bar View
struct SearchBarView: View {
    @Binding var text: String
    let onSearch: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)

                TextField("ابحث عن حملة أو جمعية...", text: $text, onEditingChanged: { _ in
                    onSearch()
                })
                .textFieldStyle(.plain)

                if !text.isEmpty {
                    Button(action: { text = "" }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding(12)
            .background(Color.white)
            .cornerRadius(8)
            .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        }
    }
}

// MARK: - Filter Tabs View
struct FilterTabsView: View {
    @Binding var selectedCategory: CampaignCategory
    let onCategoryChanged: (CampaignCategory) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(CampaignCategory.allCases, id: \.self) { category in
                    FilterTabButton(
                        label: category.rawValue,
                        isSelected: selectedCategory == category,
                        action: {
                            selectedCategory = category
                            onCategoryChanged(category)
                        }
                    )
                }
            }
        }
    }
}

struct FilterTabButton: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(isSelected ? .white : Color(red: 0, green: 0.2, blue: 0.4))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color(red: 0, green: 0.667, blue: 0.667) : Color.white)
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
        }
    }
}

// MARK: - Campaign Card View (Matching Home Campaign Card)
struct CampaignCardView: View {
    let campaign: Campaign

    var categoryColor: Color {
        switch campaign.category {
        case "غذاء":
            return Color(red: 0, green: 0.667, blue: 0.667)
        case "صحة":
            return Color(red: 0.2, green: 0.4, blue: 0.8)
        case "تعليم":
            return Color(red: 0.8, green: 0.2, blue: 0.8)
        case "ملابس":
            return Color(red: 0.8, green: 0.6, blue: 0.2)
        default:
            return Color(red: 0.6, green: 0.4, blue: 0.8)
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .topLeading) {
                categoryColor

                VStack(alignment: .leading) {
                    HStack {
                        if campaign.isFeatured {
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
                        }

                        Spacer()

                        HStack(spacing: 4) {
                            Image(systemName: "tag.fill")
                                .font(.system(size: 10))
                            Text(campaign.category)
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.2))
                        .foregroundColor(.white)
                        .font(.system(size: 11, weight: .semibold))
                        .cornerRadius(4)
                    }

                    Spacer()

                    VStack(alignment: .leading, spacing: 6) {
                        Text(campaign.title)
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .lineLimit(2)

                        HStack(spacing: 4) {
                            Image(systemName: "building.2.fill")
                                .font(.system(size: 11))
                            Text(campaign.organization)
                                .font(.system(size: 11, weight: .regular))
                        }
                        .foregroundColor(.white.opacity(0.9))
                    }
                }
                .padding(16)
            }
            .frame(height: 140)

            VStack(spacing: 12) {
                Text(campaign.description)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.gray)
                    .lineLimit(2)

                // Campaign ID
                HStack(spacing: 4) {
                    Image(systemName: "doc.fill")
                        .font(.system(size: 11))
                        .foregroundColor(.gray)
                    Text("ر-2026-\(campaign.id)")
                        .font(.system(size: 11, weight: .regular))
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)

                // Goal and Collected
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 2) {
                            Text("من")
                            Text("\(Int(campaign.goal))")
                                .font(.system(size: 13, weight: .bold))
                            Text("د.ا")
                        }
                        .font(.system(size: 11, weight: .regular))
                        .foregroundColor(.gray)

                        Text("\(Int(campaign.collected))")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(categoryColor)
                    }

                    ProgressView(value: campaign.progress)
                        .tint(categoryColor)
                }

                // Progress Percentage
                HStack(spacing: 4) {
                    Text("من الهدف")
                        .font(.system(size: 11, weight: .regular))
                        .foregroundColor(.gray)

                    Spacer()

                    Text(String(format: "%.1f%%", campaign.progress * 100))
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(categoryColor)
                }

                // Stats
                HStack(spacing: 12) {
                    VStack(alignment: .center, spacing: 4) {
                        Image(systemName: "calendar.badge.plus")
                            .font(.system(size: 16))
                            .foregroundColor(.gray)

                        Text("\(Int(campaign.goal - campaign.collected) / 5000)")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                        Text("يوم متبقي")
                            .font(.system(size: 10, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)

                    VStack(alignment: .center, spacing: 4) {
                        Image(systemName: "person.2.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.gray)

                        Text("\(campaign.participants)")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                        Text("مشارك")
                            .font(.system(size: 10, weight: .regular))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                }

                // Action Buttons
                HStack(spacing: 8) {
                    HStack(spacing: 8) {
                        Image(systemName: "eye")
                            .font(.system(size: 16))

                        Image(systemName: "arrow.up.right")
                            .font(.system(size: 14))
                    }
                    .frame(height: 44)
                    .frame(maxWidth: 50)
                    .background(Color.white)
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )

                    Button(action: {}) {
                        HStack(spacing: 8) {
                            Image(systemName: "heart.fill")
                            Text("تبرع الآن")
                        }
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                        .background(categoryColor)
                        .cornerRadius(10)
                    }
                }
            }
            .padding(16)
            .background(Color.white)
        }
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Loading View
struct LoadingView: View {
    var body: some View {
        VStack(spacing: 12) {
            ProgressView()
                .tint(Color(red: 0, green: 0.667, blue: 0.667))

            Text("جاري التحميل...")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
}

// MARK: - Empty State View
struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "magnifyingglass.circle")
                .font(.system(size: 48))
                .foregroundColor(Color(red: 0, green: 0.667, blue: 0.667).opacity(0.5))

            VStack(spacing: 8) {
                Text("لم نجد حملات")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Text("جرب تغيير معايير البحث")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.gray)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Bottom Navigation
struct BottomNavigationView: View {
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

struct NavigationTabItem: View {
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
    CampaignsView()
}
