//
//  Warehouse.swift
//  lesson-requests
//
//  Created by Дмитрий on 16.07.2026.
//

import SwiftData
import Foundation

@Model
class Warehouse {
    @Relationship(deleteRule: .cascade)
        var products: [Item] = []
    var name: String
    var id: UUID
    var location: String
    var capacity: Float
    
    
    init(name: String, location: String, capacity: Float) {
        self.name = name
        self.id = UUID()
        self.location = location
        self.capacity = capacity
    }
}
