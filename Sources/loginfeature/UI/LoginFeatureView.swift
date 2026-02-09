//
//  LoginFeatureView.swift
//  loginfeature
//
//  Created by Alan on 2/8/26.
//

import SwiftUI

/// A reusable login “widget” that can be embedded into any host app.
///
/// UI behavior:
/// - Renders as an icon button (top-right in typical placement).
/// - Tap toggles an animated overlay panel.
/// - If logged out, panel shows Email + Password + Login.
/// - If logged in, panel shows current session summary + Logout.
///
/// Data flow:
/// - Host provides a binding to its session state.
/// - The feature writes to that binding on login/logout/restore.
public struct LoginFeatureView: View {

    // Host-owned session state
    @Binding private var session: AuthSession?

    // Dependencies injected from the host
    private let authService: AuthService
    private let sessionStore: SessionStore

    @StateObject private var viewModel: LoginViewModel

    /// Create the LoginFeature view.
    ///
    /// - Parameters:
    ///   - session: Host binding that will be updated by the feature.
    ///   - authService: Concrete implementation of `AuthService`.
    ///   - sessionStore: Concrete implementation of `SessionStore`.
    public init(
        session: Binding<AuthSession?>,
        authService: AuthService,
        sessionStore: SessionStore
    ) {
        self._session = session
        self.authService = authService
        self.sessionStore = sessionStore

        // Build the VM with a sink that writes back into the host binding.
        _viewModel = StateObject(wrappedValue: LoginViewModel(
            authService: authService,
            sessionStore: sessionStore,
            onSessionChanged: { newSession in
                session.wrappedValue = newSession
            }
        ))
    }

    public var body: some View {
        ZStack(alignment: .topTrailing) {
            // Icon button
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                    viewModel.isExpanded.toggle()
                }
            } label: {
                Image(systemName: iconName)
                    .imageScale(.large)
                    .accessibilityLabel(accessibilityLabel)
            }

            // Overlay panel
            if viewModel.isExpanded {
                overlayPanel
                    .transition(.scale.combined(with: .opacity))
                    .zIndex(1)
            }
        }
        .onAppear {
            Task { await viewModel.restoreSessionIfNeeded() }
        }
    }

    private var iconName: String {
        (session != nil) ? "person.crop.circle.fill" : "person.crop.circle"
    }

    private var accessibilityLabel: String {
        (session != nil) ? "Account (Logged in)" : "Account (Logged out)"
    }

    private var canSubmit: Bool {
        !viewModel.email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !viewModel.password.isEmpty
    }

    private var overlayPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(session == nil ? "Sign In" : "Account")
                    .font(.headline)
                Spacer()
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                        viewModel.isExpanded = false
                    }
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .imageScale(.large)
                        .accessibilityLabel("Close")
                }
            }

            if let session {
                loggedInView(session: session)
            } else {
                loggedOutView
            }

            if let error = viewModel.errorMessage {
                Text(error)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }
        }
        .padding(14)
        .frame(width: 320)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(.quaternary, lineWidth: 1)
        )
        .padding(.top, 8)
        .padding(.trailing, 8)
    }

    private func loggedInView(session: AuthSession) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            VStack(alignment: .leading, spacing: 4) {
                Text(session.displayName ?? session.email)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(session.userID)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Divider()

            Button(role: .destructive) {
                Task { await viewModel.logoutTapped() }
            } label: {
                HStack {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                    Text("Log out")
                }
            }
            .disabled(viewModel.isBusy)
        }
    }

    private var loggedOutView: some View {
        VStack(alignment: .leading, spacing: 10) {
            TextField("Email", text: $viewModel.email)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.emailAddress)
                .textContentType(.username)

            SecureField("Password", text: $viewModel.password)
                .textContentType(.password)

            Button {
                Task { await viewModel.loginTapped() }
            } label: {
                HStack {
                    Spacer()
                    if viewModel.isBusy {
                        ProgressView()
                    } else {
                        Text("Log in")
                            .fontWeight(.semibold)
                    }
                    Spacer()
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(!canSubmit || viewModel.isBusy)
        }
    }
}

#Preview {
    struct Host: View {
        @State var session: AuthSession? = nil

        private let store: SessionStore = InMemorySessionStore()
        private let auth: AuthService = StubAuthService()

        var body: some View {
            VStack {
                HStack {
                    Spacer()
                    LoginFeatureView(session: $session, authService: auth, sessionStore: store)
                }
                .padding()

                if let session {
                    Text("Logged in: \(session.email)")
                } else {
                    Text("Logged out")
                }
                Spacer()
            }
        }
    }

    return Host()
}
