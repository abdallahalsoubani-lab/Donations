import Foundation
import Combine

@MainActor
final class StatisticsViewModel: ObservableObject {
    @Published var statistics: [StatisticValue] = []
    @Published var completedCampaigns: [CompletedCampaign] = []
    @Published var annualReports: [AnnualReport] = []
    @Published var chartData: [ChartDataPoint] = []
    @Published var isLoading = false

    private let apiClient: APIClient

    init(apiClient: APIClient = AppDependencies.shared.apiClient) {
        self.apiClient = apiClient
        loadData()
    }

    func loadData() {
        isLoading = true

        // Mock data
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            // Statistics
            self.statistics = [
                StatisticValue(
                    icon: "checkmark.circle.fill",
                    value: "1.8M",
                    label: "المبالغ المؤكدة",
                    iconColor: (0.2, 0.4, 0.8),
                    percentage: "من توزيعها 85.7%",
                    percentageColor: (0.2, 0.4, 0.8)
                ),
                StatisticValue(
                    icon: "dollarsign.circle.fill",
                    value: "2.1M",
                    label: "إجمالي التبرعات",
                    iconColor: (0.2, 0.8, 0.2),
                    percentage: "+15% من السنة الماضية",
                    percentageColor: (0.2, 0.8, 0.2)
                ),
                StatisticValue(
                    icon: "doc.fill",
                    value: "142",
                    label: "حملة مكتملة",
                    iconColor: (1.0, 0.6, 0.2),
                    percentage: "جميعها موثقة",
                    percentageColor: (1.0, 0.6, 0.2)
                ),
                StatisticValue(
                    icon: "person.2.fill",
                    value: "3,421",
                    label: "أسرة مستفيدة",
                    iconColor: (0.8, 0.2, 0.8),
                    percentage: "موثق رسمياً",
                    percentageColor: (0.8, 0.2, 0.8)
                )
            ]

            // Completed Campaigns
            self.completedCampaigns = [
                CompletedCampaign(
                    id: "1",
                    title: "حملة الشتاء 2025",
                    organization: "جمعية الدفاع - ل-2025-045",
                    image: "winter",
                    targetAmount: 80000,
                    collectedAmount: 85000,
                    participantsCount: 234,
                    status: "مكتملة"
                ),
                CompletedCampaign(
                    id: "2",
                    title: "كسوة العيد",
                    organization: "جمعية البر - ل-2025-038",
                    image: "eid",
                    targetAmount: 60000,
                    collectedAmount: 62000,
                    participantsCount: 187,
                    status: "مكتملة"
                )
            ]

            // Annual Reports
            self.annualReports = [
                AnnualReport(id: "1", year: 2025, fileSize: "2.4 MB", fileFormat: "PDF"),
                AnnualReport(id: "2", year: 2024, fileSize: "2.4 MB", fileFormat: "PDF")
            ]

            // Chart Data
            self.chartData = [
                ChartDataPoint(month: "يناير", value1: 250, value2: 200),
                ChartDataPoint(month: "فبراير", value1: 300, value2: 250),
                ChartDataPoint(month: "مارس", value1: 280, value2: 220),
                ChartDataPoint(month: "أبريل", value1: 350, value2: 300),
                ChartDataPoint(month: "مايو", value1: 280, value2: 230),
                ChartDataPoint(month: "يونيو", value1: 320, value2: 280),
                ChartDataPoint(month: "يوليو", value1: 400, value2: 320),
                ChartDataPoint(month: "أغسطس", value1: 420, value2: 350),
                ChartDataPoint(month: "سبتمبر", value1: 390, value2: 380),
            ]

            self.isLoading = false
        }
    }
}
