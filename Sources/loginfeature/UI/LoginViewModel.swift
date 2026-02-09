//
//  LoginViewModel.swift
//  loginfeature
//
//  Created by Alan on 2/8/26.
//

import Foundation
import SwiftUI

/// ViewModel for the reusable LoginFeature UI.
///
/// Responsibilities:
/// - Own transient UI state (expanded/collapsed, field text, loading, error text)
/// - Call the injected `AuthService` to login/logout
/// - Persist the current session via the injected `SessionStore`
/// - Notify the host when the session changes via `onSessionChanged`
@MainActor
final class LoginViewModel: ObservableObject {

    // MARK: - UI State

    @Published var isExpanded: Bool = false
    @Published var email: String = ""
    @Published var password: String = ""

    @Published private(set) var session: AuthSession? = nil
    @Published private(set) var isBusy: Bool = false
    @Published var errorMessage: String? = nil

    // MARK: - Dependencies

    private let authService: AuthService
    private let sessionStore: SessionStore
    private let onSessionChanged: (AuthSession?) -> Void

    // MARK: - Init

    init(
        authService: AuthService,
        sessionStore: SessionStore,
        onSessionChanged: @escaping (AuthSession?) -> Void = { _ in }
    ) {
        self.authService = authService
        self.sessionStore = sessionStore
        self.onSessionChanged = onSessionChanged
    }

    // MARK: - Derived UI

    var isLoggedIn: Bool { session != nil }

    var displayName: String {
        // If your AuthSession has a better display name (e.g., `displayName`), use it.
        // We keep it safe: fall back to email.
        if let s = session {
            // Try to use common property names without hard dependency.
            // (If you rename, it’s easy to adjust here.)
            if let name = (Mirror(reflecting: s).children.first { $0.label == "displayName" }?.value as? String), !name.isEmpty {
                return name
            }
            return s.email
        }
        return ""
    }

    // MARK: - Public actions

    func toggleExpanded() {
        withAnimation(.spring(response: 0.28, dampingFraction: 0.92)) {
            isExpanded.toggle()
        }
        errorMessage = nil
    }

    /// Call once from the view (e.g., `.task { await vm.restoreSessionIfNeeded() }`).
    func restoreSessionIfNeeded() async {
        guard session == nil else { return }
        let saved = await sessionStore.load()
        applySession(saved)

        // If we restored a session, keep the widget collapsed by default.
        if saved != nil {
            isExpanded = false
        }
    }

    func loginTapped() async {
        errorMessage = nil
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedPassword = password

        guard !trimmedEmail.isEmpty else {
            errorMessage = "Email is required."
            return
        }
        guard !trimmedPassword.isEmpty else {
            errorMessage = "Password is required."
            return
        }

        isBusy = true
        defer { isBusy = false }

        do {
            let newSession = try await authService.login(email: trimmedEmail, password: trimmedPassword)
            await sessionStore.save(session: newSession)
            applySession(newSession)

            // Collapse after successful login.
            withAnimation(.spring(response: 0.28, dampingFraction: 0.92)) {
                isExpanded = false
            }
        } catch {
            // Map domain errors to friendly UI.
            errorMessage = mapErrorToMessage(error)
        }
    }

    func logoutTapped() async {
        errorMessage = nil
        isBusy = true
        defer { isBusy = false }

        // Best-effort logout call.
        await authService.logout()

        await sessionStore.clear()
        applySession(nil)

        // Expand after logout so the user sees the login fields again.
        withAnimation(.spring(response: 0.28, dampingFraction: 0.92)) {
            isExpanded = true
        }
    }

    // MARK: - Helpers

    private func applySession(_ newSession: AuthSession?) {
        self.session = newSession

        if let s = newSession {
            // Keep the email field aligned with the session.
            self.email = s.email
            // Never persist password in the VM.
            self.password = ""
        } else {
            // Logged out.
            self.password = ""
        }

        onSessionChanged(newSession)
    }

    private func mapErrorToMessage(_ error: Error) -> String {
        let authError = AuthError.from(error)

        switch authError {
        case .invalidCredentials:
            return "Invalid email or password."
        case .networkUnavailable:
            return "Network unavailable. Please try again."
        case .server(let message):
            return message
        case .cancelled:
            return "Cancelled."
        case .unknown(let message):
            return message.isEmpty ? "Something went wrong. Please try again." : message
        }
    }
}
