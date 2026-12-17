import Foundation
import Security

// MARK: - Token Store

/// Defines secure storage for authentication tokens.
protocol TokenStoreProtocol {
    func save(accessToken: String, refreshToken: String) throws
    func accessToken() -> String?
    func refreshToken() -> String?
    func clear()
}

// MARK: - Keychain Token Store

/// Stores access and refresh tokens in the iOS Keychain.
final class KeychainTokenStore: TokenStoreProtocol {

    private let service = Bundle.main.bundleIdentifier ?? "com.happyguleria.ShopSphere"
    private let accessTokenKey = "shopsphere.auth.access-token"
    private let refreshTokenKey = "shopsphere.auth.refresh-token"

    func save(accessToken: String, refreshToken: String) throws {
        try set(accessToken, for: accessTokenKey)
        try set(refreshToken, for: refreshTokenKey)
    }

    func accessToken() -> String? { get(for: accessTokenKey) }
    func refreshToken() -> String? { get(for: refreshTokenKey) }

    func clear() {
        delete(for: accessTokenKey)
        delete(for: refreshTokenKey)
    }

    // MARK: Private Keychain Operations

    private func set(_ value: String, for key: String) throws {
        let data = Data(value.utf8)
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key
        ]
        let status = SecItemUpdate(
            query as CFDictionary,
            [kSecValueData as String: data] as CFDictionary
        )

        if status == errSecItemNotFound {
            var item = query
            item[kSecValueData as String] = data
            let addStatus = SecItemAdd(item as CFDictionary, nil)
            guard addStatus == errSecSuccess else {
                throw TokenStoreError.keychainStatus(addStatus)
            }
        } else if status != errSecSuccess {
            throw TokenStoreError.keychainStatus(status)
        }
    }

    private func get(for key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        var result: CFTypeRef?
        guard SecItemCopyMatching(query as CFDictionary, &result) == errSecSuccess,
              let data = result as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    private func delete(for key: String) {
        SecItemDelete([
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key
        ] as CFDictionary)
    }
}

// MARK: - Token Store Error

enum TokenStoreError: Error {
    case keychainStatus(OSStatus)
}
