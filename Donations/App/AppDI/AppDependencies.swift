import Foundation

final class AppDependencies {
    static let shared = AppDependencies()

    let apiClient: APIClient
    let environment: AppEnvironment

    init() {
        self.environment = AppEnvironment.shared
        self.apiClient = APIClient(baseURL: environment.apiBaseURL)
    }
}
