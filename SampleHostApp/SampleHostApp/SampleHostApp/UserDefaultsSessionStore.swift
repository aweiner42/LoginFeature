//
//  UserDefaultsSessionStore.swift
//  SampleHostApp
//
//  Created by Alan on 2/9/26.
//


import Foundation
import loginfeature

/// Host-side persistence implementation.
/// Stores AuthSession as JSON in UserDefaults (sample-friendly).
public actor UserDefaultsSessionStore: SessionStore {

    private let key = "SampleHostApp.AuthSession"

    public init() {}

    public func load() async -> AuthSession? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        do {
            return try JSONDecoder().decode(AuthSession.self, from: data)
        } catch {
            // If decoding fails, treat as logged out.
            return nil
        }
    }

    public func save(session: AuthSession) async {
        do {
            let data = try JSONEncoder().encode(session)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            // For sample: ignore persistence failures.
        }
    }

    public func clear() async {
        UserDefaults.standard.removeObject(forKey: key)
    }
}