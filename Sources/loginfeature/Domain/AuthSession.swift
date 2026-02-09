//
//  AuthSession.swift
//  loginfeature
//
//  Created by Alan on 2/8/26.
//

import Foundation

/// A lightweight representation of an authenticated user session.
///
/// Notes:
/// - Keep this model small and stable so it can be shared across app targets.
/// - Tokens are modeled as strings here; a real implementation may use Keychain storage
///   and/or opaque token types.
public struct AuthSession: Codable, Equatable, Sendable {

    /// Stable identifier for the authenticated user.
    public let userID: String

    /// Email used to authenticate (if applicable).
    public let email: String

    /// Optional friendly display name.
    public let displayName: String?

    /// Access token (or equivalent credential) used for authenticated API calls.
    public let accessToken: String

    /// Optional refresh token for renewing access.
    public let refreshToken: String?

    /// When the session was created.
    public let createdAt: Date

    /// Optional expiry; if nil, the host decides validity.
    public let expiresAt: Date?

    public init(
        userID: String,
        email: String,
        displayName: String? = nil,
        accessToken: String,
        refreshToken: String? = nil,
        createdAt: Date = Date(),
        expiresAt: Date? = nil
    ) {
        self.userID = userID
        self.email = email
        self.displayName = displayName
        self.accessToken = accessToken
        self.refreshToken = refreshToken
        self.createdAt = createdAt
        self.expiresAt = expiresAt
    }

    /// Convenience for UI / flow control.
    public var isExpired: Bool {
        guard let expiresAt else { return false }
        return Date() >= expiresAt
    }
}
