//
//  LabWeek11App.swift
//  LabWeek11
//
//  Created by Jason TIo on 08/05/26.
//

import SwiftUI
import SwiftData

@main
struct LabWeek11App: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Company.self,
            Project.self,
            Employee.self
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
