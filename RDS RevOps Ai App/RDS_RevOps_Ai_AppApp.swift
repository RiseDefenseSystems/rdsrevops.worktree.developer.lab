//
//  RDS_RevOps_Ai_AppApp.swift
//  RDS RevOps Ai App
//
//  Created by RDS Ai RevOps on 11/23/25.
//

import SwiftUI
import SwiftData

@main
struct RDS_RevOps_Ai_AppApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
