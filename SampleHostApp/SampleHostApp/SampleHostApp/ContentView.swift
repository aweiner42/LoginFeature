//
//  ContentView.swift
//  SampleHostApp
//
//  Created by Alan on 2/9/26.
//

import SwiftUI
import loginfeature

struct ContentView: View {
    let appShell: AppShell

    @State private var session: AuthSession? = nil

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Spacer()
                LoginFeatureView(
                    session: $session,
                    authService: appShell.authService,
                    sessionStore: appShell.sessionStore
                )
            }

            Group {
                if let session {
                    Text("Logged in as: \(session.email)")
                        .font(.headline)
                    Text("UserID: \(session.userID)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                } else {
                    Text("Logged out")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()
        }
        .padding()
    }
}
