import Foundation
import Alamofire

final class APIClient {
    private let baseURL: String
    private let session: Session

    init(baseURL: String) {
        self.baseURL = baseURL
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 60
        self.session = Session(configuration: configuration)
    }

    // MARK: - GET Request
    func get<T: Decodable>(
        endpoint: String,
        parameters: [String: Any]? = nil
    ) async throws -> T {
        let url = baseURL + endpoint
        guard let finalURL = URL(string: url) else {
            throw NetworkError.invalidURL
        }

        let request = session.request(finalURL, parameters: parameters)
        return try await decodeResponse(request)
    }

    // MARK: - POST Request
    func post<T: Decodable>(
        endpoint: String,
        body: [String: Any]
    ) async throws -> T {
        let url = baseURL + endpoint
        guard let finalURL = URL(string: url) else {
            throw NetworkError.invalidURL
        }

        let request = session.request(
            finalURL,
            method: .post,
            parameters: body,
            encoding: JSONEncoding.default
        )
        return try await decodeResponse(request)
    }

    // MARK: - Decode Response
    private func decodeResponse<T: Decodable>(_ request: DataRequest) async throws -> T {
        return try await withCheckedThrowingContinuation { continuation in
            request.responseDecodable(of: T.self) { response in
                switch response.result {
                case .success(let value):
                    continuation.resume(returning: value)
                case .failure(let error):
                    let networkError = self.mapError(error, statusCode: response.response?.statusCode)
                    continuation.resume(throwing: networkError)
                }
            }
        }
    }

    private func mapError(_ error: Error, statusCode: Int?) -> NetworkError {
        if let statusCode = statusCode, (500...599).contains(statusCode) {
            return .serverError(statusCode: statusCode)
        }
        return .networkError(error)
    }
}
