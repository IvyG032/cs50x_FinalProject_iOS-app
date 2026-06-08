//
//  splitz_1App.swift
//  splitz_1
//
//  Created by Ivy Guan on 2025/7/20.
//

import SwiftUI
import SwiftData

@main
struct splitz_1App: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for:Task.self)
    }
}
