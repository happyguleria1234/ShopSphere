import Combine
import Foundation

// MARK: - Network Client

/// Defines the Combine-based networking contract used by data repositories.
protocol NetworkClientProtocol {

    /// Executes a URL request and publishes a decoded response model.
    func request<Response: Decodable>(
        _ request: URLRequest,
        responseType: Response.Type
    ) -> AnyPublisher<Response, NetworkError>
}

// MARK: - Network Error

/// Normalizes networking, HTTP, encoding, and decoding failures.
enum NetworkError: LocalizedError {

    case invalidResponse
    case invalidCredentials
    case httpStatus(Int)
    case transport(Error)
    case decoding(Error)
    case encoding(Error)

    // MARK: User-Facing Description

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return AppStrings.Network.invalidResponse

        case .invalidCredentials:
            return AppStrings.Network.invalidCredentials

        case .httpStatus(let statusCode):
            // Exclude 401 since it is handled separately with .invalidCredentials
            if statusCode == 401 {
                return nil
            }
            return AppStrings.Network.message(for: statusCode)

        case .transport:
            return AppStrings.Network.noInternet

        case .decoding:
            return AppStrings.Network.decodingFailed

        case .encoding:
            return AppStrings.Network.requestEncodingFailed
        }
    }

    // MARK: Error Mapping

    /// Converts framework errors into the app's networking error type.
    static func map(_ error: Error) -> NetworkError {
        if let networkError = error as? NetworkError {
            return networkError
        }

        if error is DecodingError {
            return .decoding(error)
        }

        return .transport(error)
    }
}

// MARK: - Network Client Implementation

/// Performs HTTP requests with URLSession and exposes results as Combine publishers.
final class NetworkClient: NetworkClientProtocol {

    // MARK: Dependencies

    private let session: URLSession
    private let decoder: JSONDecoder

    // MARK: Initialization

    init(
        session: URLSession = .shared,
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.session = session
        self.decoder = decoder
    }

    // MARK: Request

    /// Sends the request, validates its HTTP response, and decodes its body.
    func request<Response: Decodable>(
        _ request: URLRequest,
        responseType: Response.Type
    ) -> AnyPublisher<Response, NetworkError> {

        session.dataTaskPublisher(for: request)
            .tryMap { output -> Data in
                guard let response = output.response as? HTTPURLResponse else {
                    throw NetworkError.invalidResponse
                }

                if response.statusCode == 401 {
                    throw NetworkError.invalidCredentials
                }
                if response.statusCode == 400 {
                    throw NetworkError.invalidCredentials
                }

                guard (200..<300).contains(response.statusCode) else {
                    throw NetworkError.httpStatus(response.statusCode)
                }

                return output.data
            }
            .decode(type: responseType, decoder: decoder)
            .handleEvents(receiveOutput: { response in
                print("NetworkClient received response: \(response)")
            })
            .mapError { error in
                // Handle specific error types
                if let urlError = error as? URLError {
                    // You can add custom handling for different URLError codes if needed
                    return .transport(urlError)
                } else if let decodingError = error as? DecodingError {
                    return .decoding(decodingError)
                } else if let networkError = error as? NetworkError {
                    return networkError
                } else if let NSError = error as NSError?, NSError.domain == NSURLErrorDomain {
                    return .transport(error)
                } else {
                    // Fallback for any unexpected errors
                    return .transport(error)
                }
            }
            .eraseToAnyPublisher()
    }
}

