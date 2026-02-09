
//
//  InMemorySessionStore.swift
//  LoginFeature
//  Created by Alan on 2/8/26.
//
//
//  A simple in-memory implementation of SessionStore.
//  Intended for demos, previews, tests, and playground use.
//  No persistence, no platform dependencies.
//

import Foundation

/// A lightweight, in-memory session store.
/// This satisfies the Domain `SessionStore` protocol.
public actor InMemorySessionStore: SessionStore {

    private var currentSession: AuthSession?
    
    public init() {}

    public init(initialSession: AuthSession? = nil) {
        self.currentSession = initialSession
    }

    /// Loads the currently stored session, if any.
    public func load() async -> AuthSession? {
        return currentSession
    }

    /// Persists the given session in memory.
    public func save(session: AuthSession) async {
        currentSession = session
    }

    /// Clears the stored session.
    public func clear() async {
        currentSession = nil
    }
}
