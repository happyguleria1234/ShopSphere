import Foundation

// MARK: - Login Request

/// Request body sent to the authentication endpoint.
struct LoginRequestDTO: Encodable {
    let username: String
    let password: String
    let expiresInMins: Int

    init(username: String, password: String, expiresInMins: Int = 30) {
        self.username = username
        self.password = password
        self.expiresInMins = expiresInMins
    }
}

// MARK: - Login Response

/// Authentication response containing the user summary and both tokens.
struct LoginResponseDTO: Decodable {
    let id: Int
    let username: String
    let email: String
    let accessToken: String
    let refreshToken: String
}

// MARK: - Current User

/// User profile returned by GET /auth/me.
struct AuthUserDTO: Decodable {
    let id: Int
    let username: String
    let email: String
    let firstName: String
    let lastName: String
    let image: String?
}

// MARK: - Refresh Session

/// Request body sent to POST /auth/refresh.
struct RefreshTokenRequestDTO: Encodable {
    let refreshToken: String
    let expiresInMins: Int

    init(refreshToken: String, expiresInMins: Int = 30) {
        self.refreshToken = refreshToken
        self.expiresInMins = expiresInMins
    }
}

/// Rotated token pair returned by POST /auth/refresh.
struct RefreshTokenResponseDTO: Decodable {
    let accessToken: String
    let refreshToken: String
}
