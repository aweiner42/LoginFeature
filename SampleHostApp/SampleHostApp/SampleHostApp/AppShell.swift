//
//  AppShell.swift
//  SampleHostApp
//
//  Created by Alan on 2/9/26.
//


import Foundation
import loginfeature

/// Composition root: owns long-lived services and wires dependencies.
final class AppShell {
    let authService: AuthService
    let sessionStore: SessionStore

    init() {
        // Host creates concrete adapters that implement feature ports.
        self.sessionStore = UserDefaultsSessionStore()
        self.authService = HostAuthService()
    }
}