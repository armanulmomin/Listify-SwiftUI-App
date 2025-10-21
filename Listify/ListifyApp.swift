//
//  ListifyApp.swift
//  Listify
//
//  Created by Arman on 21/10/25.
//

import SwiftUI
import SwiftData

@main
struct ListifyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Destination.self)
    }
}
