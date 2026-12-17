import Foundation
protocol NetworkClientProtocol { func send<Response: Decodable>(_ request: URLRequest) async throws -> Response }
enum NetworkError: LocalizedError {
    case invalidResponse, httpStatus(Int)
    var errorDescription: String? {
        switch self {
        case .invalidResponse: return "The server returned an invalid response."
        case .httpStatus(let code): return "The request failed (HTTP \(code))."
        }
    }
}
final class NetworkClient: NetworkClientProtocol {
    func send<Response: Decodable>(_ request: URLRequest) async throws -> Response {
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse else { throw NetworkError.invalidResponse }
        guard (200..<300).contains(http.statusCode) else { throw NetworkError.httpStatus(http.statusCode) }
        return try JSONDecoder().decode(Response.self, from: data)
    }
}
