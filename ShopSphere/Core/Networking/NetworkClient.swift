import Combine
import Foundation

// MARK: - Network Client

/// Defines the Combine-based networking contract used by data repositories.
protocol NetworkClientProtocol {
    func request<Response: Decodable>(
        _ request: URLRequest,
        responseType: Response.Type
    ) -> AnyPublisher<Response, NetworkError>
}

// MARK: - Network Error

/// Normalizes networking, HTTP, encoding, decoding, and token-storage failures.
enum NetworkError: LocalizedError {
    case invalidResponse
    case invalidCredentials
    case httpStatus(Int)
    case transport(Error)
    case decoding(Error)
    case encoding(Error)
    case tokenStorage

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return AppStrings.Network.invalidResponse
        case .invalidCredentials:
            return AppStrings.Network.invalidCredentials
        case .httpStatus(let statusCode):
            return AppStrings.Network.message(for: statusCode)
        case .transport:
            return AppStrings.Network.noInternet
        case .decoding:
            return AppStrings.Network.decodingFailed
        case .encoding:
            return AppStrings.Network.requestEncodingFailed
        case .tokenStorage:
            return AppStrings.Network.tokenStorageFailed
        }
    }

    /// Converts framework and token-store errors into the app's network error type.
    static func map(_ error: Error) -> NetworkError {
        if let networkError = error as? NetworkError {
            return networkError
        }
        if error is TokenStoreError {
            return .tokenStorage
        }
        if error is DecodingError {
            return .decoding(error)
        }
        if let urlError = error as? URLError {
            return .transport(urlError)
        }
        return .transport(error)
    }
}

// MARK: - Network Client Implementation

/// Performs HTTP requests with URLSession and decodes successful responses.
final class NetworkClient: NetworkClientProtocol {

    private let session: URLSession
    private let decoder: JSONDecoder

    init(session: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
    }

    func request<Response: Decodable>(
        _ request: URLRequest,
        responseType: Response.Type
    ) -> AnyPublisher<Response, NetworkError> {
        session.dataTaskPublisher(for: request)
            .tryMap { output -> Data in
                guard let response = output.response as? HTTPURLResponse else {
                    throw NetworkError.invalidResponse
                }
                if response.statusCode == 401 || response.statusCode == 400 {
                    throw NetworkError.invalidCredentials
                }
                guard (200..<300).contains(response.statusCode) else {
                    throw NetworkError.httpStatus(response.statusCode)
                }
                return output.data
            }
            .decode(type: responseType, decoder: decoder)
            .mapError { NetworkError.map($0) }
            .eraseToAnyPublisher()
    }
}
