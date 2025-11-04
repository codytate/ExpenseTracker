//
//  Expense.swift
//  ExpenseTracker
//
//  Created by Cody Tate on 11/3/25.
//

import Foundation

struct Expense: Identifiable, Codable {
    var id = UUID()
    var name: String
    var amount: Double
    var category: String
    var date: Date
}
