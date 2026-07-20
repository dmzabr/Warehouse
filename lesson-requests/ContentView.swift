//
//  ContentView.swift
//  lesson-requests
//
//  Created by Дмитрий on 13.07.2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query private var warehouse: [Warehouse]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(warehouse) { warehouse in
                    VStack(alignment: .leading) {
                        Text(warehouse.name)
                            .font(.headline)
                        Text("Локация: \(warehouse.location) | Вместимость: \(warehouse.capacity, specifier: "%.0f")")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
            }
            .navigationTitle("Мои склады")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        addDummyWarehouse()
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
    
    private func addDummyWarehouse() {
        let newWarehouse = Warehouse(
            name: "Склад №\(Int.random(in: 1...100))",
            location: "Основная зона",
            capacity: 500.0
        )
        context.insert(newWarehouse)
    }
}

#Preview {
    ContentView()
}
