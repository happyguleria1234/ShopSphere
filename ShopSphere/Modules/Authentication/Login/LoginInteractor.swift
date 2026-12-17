import Foundation
protocol AuthRepositoryProtocol { func login(username: String, password: String) async throws -> LoginResponseDTO }
final class AuthRepository: AuthRepositoryProtocol {
    private let network: NetworkClientProtocol
    init(network: NetworkClientProtocol = NetworkClient()) { self.network = network }
    func login(username: String, password: String) async throws -> LoginResponseDTO {
        let url = URL(string: "https://dummyjson.com/auth/login")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(LoginRequestDTO(username: username, password: password))
        return try await network.send(request)
    }
}
final class LoginInteractor {
    private let repository: AuthRepositoryProtocol
    init(repository: AuthRepositoryProtocol = AuthRepository()) { self.repository = repository }
    func login(username: String, password: String) async throws -> LoginResponseDTO {
        try await repository.login(username: username, password: password)
    }
}
