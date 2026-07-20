//
//  Item.swift
//  lesson-requests
//
//  Created by Дмитрий on 13.07.2026.
//

import SwiftData
import Foundation

@Model
class Item {
    var id: UUID
    var name: String
    var price: Int
    var quantity: Int
    var art: String
    var occupiedSpace: Float
    var warehouse: Warehouse
    
    
    @Relationship(deleteRule: .cascade)
        var transactionItems: [TransactionItem] = []
    
    init(name: String, price: Int, quantity: Int, art: String, occupiedSpace: Float, warehouse: Warehouse) {
        self.name = name
        self.price = price
        self.quantity = quantity
        self.art = art
        self.occupiedSpace = occupiedSpace
        self.id = UUID()
        self.warehouse = warehouse
    }
}
