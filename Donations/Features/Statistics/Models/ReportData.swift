import Foundation

struct StatisticValue {
    let icon: String
    let value: String
    let label: String
    let iconColor: (red: Double, green: Double, blue: Double)
    let percentage: String
    let percentageColor: (red: Double, green: Double, blue: Double)
}

struct CompletedCampaign {
    let id: String
    let title: String
    let organization: String
    let image: String
    let targetAmount: Double
    let collectedAmount: Double
    let participantsCount: Int
    let status: String
}

struct AnnualReport {
    let id: String
    let year: Int
    let fileSize: String
    let fileFormat: String
}

struct ChartDataPoint {
    let month: String
    let value1: Double
    let value2: Double
}
