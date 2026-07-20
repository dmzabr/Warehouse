//
//  lesson_requestsApp.swift
//  lesson-requests
//
//  Created by Дмитрий on 13.07.2026.
//

import SwiftUI
import SwiftData

@main
struct lesson_requestsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [
            Enterprise.self,
            Warehouse.self,
            Transaction.self,
            Item.self,
            TransactionItem.self
        ])
    }
}
