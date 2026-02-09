//
//  SessionStore.swift
//  loginfeature
//
//  Created by Alan on 2/8/26.
//

import Foundation

/// Persistence boundary for the current authentication session.
///
/// The **Domain/UI** depend on this protocol, while **Infrastructure** provides concrete
/// implementations (e.g., in-memory for demos/tests, UserDefaults/Keychain for real apps).
///
/// Concurrency expectations:
/// - Implementations must be safe to call from multiple concurrent tasks.
/// - Prefer implementing this as an `actor` in Infrastructure.
public protocol SessionStore: Sendable {
    /// Loads a previously persisted session (if any).
    func load() async -> AuthSession?

    /// Persists the given session.
    func save(session: AuthSession) async

    /// Clears any persisted session.
    func clear() async
}
