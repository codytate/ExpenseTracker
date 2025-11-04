//
//  AddExpenseView.swift
//  ExpenseTracker
//
//  Created by Cody Tate on 11/3/25.
//

import SwiftUI

struct AddExpenseView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var expenses: [Expense]
    
    @State private var name = ""
    @State private var amount = ""
    @State private var category = "General"
    
    let categories = ["General", "Food", "Travel", "Work", "Entertainment"]
    
    var body: some View {
        NavigationView {
            Form {
                TextField("Expense name", text: $name)
                TextField("Amount", text: $amount)
                    .keyboardType(.decimalPad)
                Picker("Category", selection: $category) {
                    ForEach(categories, id: \.self) {
                        Text($0)
                    }
                }
            }
            .navigationTitle("New Expense")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if let value = Double(amount) {
                            let newExpense = Expense(
                                name: name,
                                amount: value,
                                category: category,
                                date: Date()
                            )
                            expenses.append(newExpense)
                            dismiss()
                        }
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var expenses: [Expense] = []
        var body: some View {
            AddExpenseView(expenses: $expenses)
        }
    }
    return PreviewWrapper()
}
