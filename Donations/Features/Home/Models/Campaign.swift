import Foundation

struct Campaign: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let image: String
    let category: String
    let goal: Double
    let collected: Double
    let participants: Int
    let isFeatured: Bool
    let organization: String

    var progress: Double {
        min(collected / goal, 1.0)
    }
}

struct CampaignResponse: Codable {
    let campaigns: [Campaign]
}
