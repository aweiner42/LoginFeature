//
//  AuthService.swift
//  loginfeature
//
//  Created by Alan on 2/8/26.
//


public protocol AuthService {
    /// Attempts to authenticate with the backend and returns an authenticated session on success.
    /// - Parameters:
    ///   - email: The user identifier (email/username).
    ///   - password: The plain-text password (or passcode) entered by the user.
    /// - Returns: An `AuthSession` describing the authenticated user/session.
    /// - Throws: `AuthError` (or another error type) on failure.
    func login(email: String, password: String) async throws -> AuthSession

    /// Ends the current authenticated session.
    /// Implementations should be idempotent.
    func logout() async

    /// Restores a previously persisted session (if any).
    /// - Returns: The restored `AuthSession`, or `nil` if no valid session exists.
    func restoreSession() async -> AuthSession?
}
