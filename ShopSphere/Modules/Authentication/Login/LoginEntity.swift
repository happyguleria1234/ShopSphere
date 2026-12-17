import Foundation

// MARK: - Login Request

/// Request body sent to the authentication endpoint.
struct LoginRequestDTO: Encodable {

    let username: String
    let password: String
    let expiresInMins: Int

    init(
        username: String,
        password: String,
        expiresInMins: Int = 30
    ) {
        self.username = username
        self.password = password
        self.expiresInMins = expiresInMins
    }
}

// MARK: - Login Response

/// Authentication response returned by the demo API.
struct LoginResponseDTO: Decodable {

    let id: Int
    let username: String
    let email: String
    let accessToken: String
    let refreshToken: String
}
