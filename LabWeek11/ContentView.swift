//
//  ContentView.swift
//  LabWeek11
//
//  Created by Jason TIo on 08/05/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        CompanyListView()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Company.self, Project.self, Employee.self], inMemory: true)
}
