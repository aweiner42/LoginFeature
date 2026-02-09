//
//  HostAuthService.swift
//  SampleHostApp
//
//  Created by Alan on 2/9/26.
//


import Foundation
import loginfeature

/// Host-side adapter implementing the feature's AuthService port.
/// For the sample app, it delegates to the package stub.
/// In a real app, this would call your backend / SDK.
public actor HostAuthService: AuthService {

    private let impl: StubAuthService

    public init() {
        self.impl = StubAuthService()
    }

    public func login(email: String, password: String) async throws -> AuthSession {
        try await impl.login(email: email, password: password)
    }

    public func logout() async {
        await impl.logout()
    }

    public func restoreSession() async -> AuthSession? {
        await impl.restoreSession()
    }
}