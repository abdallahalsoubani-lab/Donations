import Foundation
import Combine

@MainActor
final class CampaignsViewModel: ObservableObject {
    @Published var allCampaigns: [Campaign] = []
    @Published var filteredCampaigns: [Campaign] = []
    @Published var filterState = CampaignsFilterState()
    @Published var isLoading = false
    @Published var error: String? = nil

    private let apiClient: APIClient

    init(apiClient: APIClient = AppDependencies.shared.apiClient) {
        self.apiClient = apiClient
        loadCampaigns()
    }

    func loadCampaigns() {
        isLoading = true
        error = nil

        // Mock data for now
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.allCampaigns = [
                Campaign(
                    id: "1",
                    title: "حملة إفطار صائمين 2026",
                    description: "توفير وجبات إفطار صحية للصائمين في شهر رمضان",
                    image: "iftar",
                    category: "غذاء",
                    goal: 150000,
                    collected: 98500,
                    participants: 342,
                    isFeatured: true,
                    organization: "جمعية الخير"
                ),
                Campaign(
                    id: "2",
                    title: "علاج المرضى",
                    description: "المساعدة في تكاليف العلاج والعمليات الجراحية للمرضى غير القادرين",
                    image: "healthcare",
                    category: "صحة",
                    goal: 200000,
                    collected: 145800,
                    participants: 521,
                    isFeatured: true,
                    organization: "جمعية الشفاء"
                ),
                Campaign(
                    id: "3",
                    title: "كسوة الشتاء",
                    description: "توفير ملابس دافئة ووطائية للأطفال والعائلات المحتاجة",
                    image: "winter",
                    category: "ملابس",
                    goal: 80000,
                    collected: 52400,
                    participants: 178,
                    isFeatured: true,
                    organization: "مؤسسة الدفاع"
                ),
                Campaign(
                    id: "4",
                    title: "بناء مدرسة",
                    description: "بناء مدرسة حديثة في منطقة محرومة من الخدمات التعليمية",
                    image: "school",
                    category: "تعليم",
                    goal: 500000,
                    collected: 250000,
                    participants: 890,
                    isFeatured: false,
                    organization: "جمعية التعليم"
                ),
                Campaign(
                    id: "5",
                    title: "مياه نظيفة",
                    description: "توفير آبار مياه نظيفة للقرى المحرومة",
                    image: "water",
                    category: "صحة",
                    goal: 120000,
                    collected: 75000,
                    participants: 456,
                    isFeatured: false,
                    organization: "جمعية الماء"
                ),
                Campaign(
                    id: "6",
                    title: "دعم الأيتام",
                    description: "توفير الرعاية الصحية والتعليمية للأطفال الأيتام",
                    image: "orphans",
                    category: "تعليم",
                    goal: 300000,
                    collected: 180000,
                    participants: 650,
                    isFeatured: false,
                    organization: "جمعية الأيتام"
                )
            ]
            self.applyFilters()
            self.isLoading = false
        }
    }

    func applyFilters() {
        var filtered = allCampaigns

        // Filter by category
        if filterState.selectedCategory != .all {
            filtered = filtered.filter { $0.category == filterState.selectedCategory.rawValue }
        }

        // Filter by search
        if !filterState.searchText.isEmpty {
            filtered = filtered.filter { campaign in
                campaign.title.contains(filterState.searchText) ||
                campaign.organization.contains(filterState.searchText) ||
                campaign.description.contains(filterState.searchText)
            }
        }

        // Sort
        switch filterState.sortBy {
        case .recent:
            filtered.sort { $0.id > $1.id }
        case .mostFunded:
            filtered.sort { $0.collected > $1.collected }
        case .endingSoon:
            filtered.sort { $0.goal - $0.collected < $1.goal - $1.collected }
        }

        self.filteredCampaigns = filtered
    }

    func updateCategory(_ category: CampaignCategory) {
        filterState.selectedCategory = category
        applyFilters()
    }

    func updateSearch(_ text: String) {
        filterState.searchText = text
        applyFilters()
    }

    func updateSort(_ option: CampaignsFilterState.SortOption) {
        filterState.sortBy = option
        applyFilters()
    }
}
