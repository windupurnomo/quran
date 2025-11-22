//
//  QuranApp.swift
//  Quran
//
//  Created by Windu Purnomo on 21/11/25.
//

import SwiftUI

@main
struct QuranApp: App {

    init() {
        // Initialize app configuration and load Quran data
        AppConfiguration.initializeApp()

        #if DEBUG
        // Run validation tests in debug mode
        ValidationTests.runAllTests()
        #endif
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
