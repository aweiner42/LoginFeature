//
//  StubAuthService.swift
//  loginfeature
//
//  Created by Alan on 2/8/26.
//

import Foundation

/// A tiny in-memory stub implementation of `AuthService` for demos/tests.
///
/// Behavior:
/// - `login` succeeds if both email and password are non-empty.
/// - A successful login creates a new `AuthSession` and keeps it in-memory.
/// - `restoreSession` returns the in-memory session (if any).
/// - `logout` clears the in-memory session.
public actor StubAuthService: AuthService {

    private var current: AuthSession?

    public init(initialSession: AuthSession? = nil) {
        self.current = initialSession
    }

    public func login(email: String, password: String) async throws -> AuthSession {
        // Simulate network latency
        try? await Task.sleep(nanoseconds: 250_000_000)

        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedEmail.isEmpty, !password.isEmpty else {
            throw AuthError.invalidCredentials
        }

        // For the demo, use the email as the userID and a random UUID as the access token.
        let session = AuthSession(
            userID: trimmedEmail,
            email: trimmedEmail,
            accessToken: UUID().uuidString
        )

        self.current = session
        return session
    }

    public func logout() async {
        self.current = nil
    }

    public func restoreSession() async -> AuthSession? {
        current
    }
}
