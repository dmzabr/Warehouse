//
//  Transaction.swift
//  lesson-requests
//
//  Created by Дмитрий on 16.07.2026.
//

import Foundation
import SwiftData

@Model
class Transaction {
    var id: UUID
    var date: Date
    var type: String
    
    @Relationship(deleteRule: .cascade)
        var transactionItems: [TransactionItem] = []
    
    init(date: Date, type: String) {
        self.id = UUID()
        self.date = date
        self.type = type
    }
}
