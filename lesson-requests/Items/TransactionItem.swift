//
//  TransactionItem.swift
//  lesson-requests
//
//  Created by Дмитрий on 16.07.2026.
//

import Foundation
import SwiftData

@Model
class TransactionItem {
    var id: UUID
    var item: Item
    var transactionRecord: Transaction
    var quantity: Int
    
    init(item: Item, transactionRecord: Transaction, quantity: Int) {
        self.id = UUID()
        self.item = item
        self.transactionRecord = transactionRecord
        self.quantity = quantity
    }
}
