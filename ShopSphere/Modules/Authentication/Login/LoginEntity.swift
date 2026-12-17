import Foundation
struct LoginRequestDTO: Encodable {
    let username: String
    let password: String
    let expiresInMins: Int
    init(username: String, password: String, expiresInMins: Int = 30) {
        self.username = username; self.password = password; self.expiresInMins = expiresInMins
    }
}
struct LoginResponseDTO: Decodable {
    let id: Int
    let username: String
    let email: String
    let accessToken: String
    let refreshToken: String
}
