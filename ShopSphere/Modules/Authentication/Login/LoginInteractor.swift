import Combine
import Foundation

// MARK: - Authentication Repository

/// Describes the authentication operations available to the Login module.
protocol AuthRepositoryProtocol {

    /// Authenticates a user and publishes the login response.
    func login(
        username: String,
        password: String
    ) -> AnyPublisher<LoginResponseDTO, NetworkError>
}

// MARK: - Authentication Repository Implementation

/// Connects the Login feature to the authentication API through NetworkClient.
final class AuthRepository: AuthRepositoryProtocol {

    private let networkClient: NetworkClientProtocol
    private let baseURL = URL(string: "https://dummyjson.com")!

    init(networkClient: NetworkClientProtocol = NetworkClient()) {
        self.networkClient = networkClient
    }

    /// Creates and sends the login request.
    func login(
        username: String,
        password: String
    ) -> AnyPublisher<LoginResponseDTO, NetworkError> {

        let endpoint = baseURL.appendingPathComponent("auth/login")

        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        do {
            request.httpBody = try JSONEncoder().encode(
                LoginRequestDTO(username: username, password: password)
            )
        } catch {
            return Fail(error: NetworkError.encoding(error))
                .eraseToAnyPublisher()
        }

        return networkClient.request(
            request,
            responseType: LoginResponseDTO.self
        )
    }
}

// MARK: - Login Interactor

/// Contains the authentication use case for the Login feature.
final class LoginInteractor {

    private let repository: AuthRepositoryProtocol

    init(repository: AuthRepositoryProtocol = AuthRepository()) {
        self.repository = repository
    }

    /// Executes the login use case and returns its publisher to the Presenter.
    func login(
        username: String,
        password: String
    ) -> AnyPublisher<LoginResponseDTO, NetworkError> {

        repository.login(
            username: username,
            password: password
        )
    }
}
