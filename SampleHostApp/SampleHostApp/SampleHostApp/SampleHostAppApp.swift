//
//  SampleHostAppApp.swift
//  SampleHostApp
//
//  Created by Alan on 2/9/26.
//

import SwiftUI

@main
struct SampleHostAppApp: App {
    private let appShell = AppShell()

    var body: some Scene {
        WindowGroup {
            ContentView(appShell: appShell)
        }
    }
}
