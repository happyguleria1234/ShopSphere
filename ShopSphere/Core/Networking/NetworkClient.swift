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
    case httpStatus(Int)
    case transport(Error)
    case decoding(Error)
    case encoding(Error)

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "The server returned an invalid response."

        case .httpStatus(let statusCode):
            return "The request failed with status code \(statusCode)."

        case .transport(let error):
            return error.localizedDescription

        case .decoding:
            return "We couldn't read the server response."

        case .encoding:
            return "We couldn't prepare the request."
        }
    }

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

    private let session: URLSession
    private let decoder: JSONDecoder

    init(
        session: URLSession = .shared,
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.session = session
        self.decoder = decoder
    }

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
