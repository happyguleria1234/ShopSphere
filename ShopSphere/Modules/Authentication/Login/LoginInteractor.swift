import Combine
import Foundation

// MARK: - Authentication Repository

/// Describes authentication and session operations used by the app.
protocol AuthRepositoryProtocol {
    func login(username: String, password: String) -> AnyPublisher<LoginResponseDTO, NetworkError>
    func currentUser() -> AnyPublisher<AuthUserDTO, NetworkError>
    func refreshSession() -> AnyPublisher<RefreshTokenResponseDTO, NetworkError>
    func logout()
}

// MARK: - Authentication Repository Implementation

/// Connects authentication use cases to DummyJSON and securely stores tokens.
final class AuthRepository: AuthRepositoryProtocol {

    private let networkClient: NetworkClientProtocol
    private let tokenStore: TokenStoreProtocol
    private let baseURL = URL(string: "https://dummyjson.com")!

    init(
        networkClient: NetworkClientProtocol = NetworkClient(),
        tokenStore: TokenStoreProtocol = KeychainTokenStore()
    ) {
        self.networkClient = networkClient
        self.tokenStore = tokenStore
    }

    // MARK: Login

    /// Logs in and saves the returned access and refresh tokens to Keychain.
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
            return Fail(error: NetworkError.encoding(error)).eraseToAnyPublisher()
        }

        return networkClient.request(request, responseType: LoginResponseDTO.self)
            .tryMap { [tokenStore] response in
                do {
                    try tokenStore.save(
                        accessToken: response.accessToken,
                        refreshToken: response.refreshToken
                    )
                } catch {
                    throw NetworkError.tokenStorage
                }
                return response
            }
            .mapError { NetworkError.map($0) }
            .eraseToAnyPublisher()
    }

    // MARK: Current User

    /// Fetches the signed-in user's profile using the saved access token.
    func currentUser() -> AnyPublisher<AuthUserDTO, NetworkError> {
        guard let token = tokenStore.accessToken() else {
            return Fail(error: NetworkError.invalidCredentials).eraseToAnyPublisher()
        }

        let endpoint = baseURL.appendingPathComponent("auth/me")
        var request = URLRequest(url: endpoint)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        return networkClient.request(request, responseType: AuthUserDTO.self)
    }

    // MARK: Refresh Session

    /// Exchanges the saved refresh token for a new access/refresh token pair.
    func refreshSession() -> AnyPublisher<RefreshTokenResponseDTO, NetworkError> {
        guard let refreshToken = tokenStore.refreshToken() else {
            return Fail(error: NetworkError.invalidCredentials).eraseToAnyPublisher()
        }

        let endpoint = baseURL.appendingPathComponent("auth/refresh")
        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        do {
            request.httpBody = try JSONEncoder().encode(
                RefreshTokenRequestDTO(refreshToken: refreshToken)
            )
        } catch {
            return Fail(error: NetworkError.encoding(error)).eraseToAnyPublisher()
        }

        return networkClient.request(request, responseType: RefreshTokenResponseDTO.self)
            .tryMap { [tokenStore] response in
                do {
                    try tokenStore.save(
                        accessToken: response.accessToken,
                        refreshToken: response.refreshToken
                    )
                } catch {
                    throw NetworkError.tokenStorage
                }
                return response
            }
            .mapError { NetworkError.map($0) }
            .eraseToAnyPublisher()
    }

    // MARK: Logout

    func logout() {
        tokenStore.clear()
    }
}

// MARK: - Login Interactor

/// Contains the authentication use cases exposed to the Login Presenter.
final class LoginInteractor {

    private let repository: AuthRepositoryProtocol

    init(repository: AuthRepositoryProtocol = AuthRepository()) {
        self.repository = repository
    }

    func login(username: String, password: String) -> AnyPublisher<LoginResponseDTO, NetworkError> {
        repository.login(username: username, password: password)
    }

    /// Loads the current user and automatically refreshes an expired access token once.
    func currentUser() -> AnyPublisher<AuthUserDTO, NetworkError> {
        repository.currentUser()
            .catch { [repository] error -> AnyPublisher<AuthUserDTO, NetworkError> in
                guard case .invalidCredentials = error else {
                    return Fail(error: error).eraseToAnyPublisher()
                }

                return repository.refreshSession()
                    .flatMap { _ in repository.currentUser() }
                    .eraseToAnyPublisher()
            }
            .eraseToAnyPublisher()
    }

    func refreshSession() -> AnyPublisher<RefreshTokenResponseDTO, NetworkError> {
        repository.refreshSession()
    }

    func logout() {
        repository.logout()
    }
}
