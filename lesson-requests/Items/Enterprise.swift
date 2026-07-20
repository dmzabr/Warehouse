//
//  Untitled.swift
//  lesson-requests
//
//  Created by Дмитрий on 13.07.2026.
//

import SwiftData
import Foundation

@Model
class Enterprise {
    var id: UUID
    var name: String
    
    init(name: String) {
        self.id = UUID()
        self.name = name
    }
}
