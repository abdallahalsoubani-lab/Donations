import Foundation

enum CampaignCategory: String, CaseIterable {
    case all = "الكل"
    case food = "غذاء"
    case education = "تعليم"
    case health = "صحة"
    case clothing = "ملابس"
    case housing = "إسكان"

    var id: String {
        self.rawValue
    }
}

struct CampaignsFilterState {
    var selectedCategory: CampaignCategory = .all
    var searchText: String = ""
    var sortBy: SortOption = .recent

    enum SortOption {
        case recent
        case mostFunded
        case endingSoon
    }
}
