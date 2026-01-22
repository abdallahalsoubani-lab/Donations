import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var campaigns: [Campaign] = []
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
            self.campaigns = [
                Campaign(
                    id: "1",
                    title: "كسوة الشتاء",
                    description: "توفير ملابس دافئة للأطفال والعائلات المحتاجة",
                    image: "winter",
                    category: "ملابس",
                    goal: 52400,
                    collected: 20000,
                    participants: 178,
                    isFeatured: true,
                    organization: "مؤسسة الدفاع"
                ),
                Campaign(
                    id: "2",
                    title: "علاج المرضى",
                    description: "دعم علاج المرضى في المستشفيات الحكومية",
                    image: "healthcare",
                    category: "صحة",
                    goal: 145800,
                    collected: 80000,
                    participants: 521,
                    isFeatured: false,
                    organization: "المؤسسة الطبية"
                )
            ]
            self.isLoading = false
        }
    }
}
