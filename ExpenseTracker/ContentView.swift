//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by Cody Tate on 11/3/25.
//

import SwiftUI

struct ContentView: View {
    @State private var expenses: [Expense] = []
    @State private var showingAddExpense = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(Array(expenses.enumerated()), id: \.offset) { index, expense in
                    VStack(alignment: .leading) {
                        Text(expense.name)
                            .font(.headline)
                        Text(expense.amount, format: .currency(code: "USD"))
                        + Text(" • ")
                        + Text(expense.category)
                            .foregroundColor(Color.secondary)
                    }
                }
                .onDelete(perform: removeExpense)
            }
            .navigationTitle("Expenses")
            .toolbar {
                Button {
                    showingAddExpense = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddExpense) {
                AddExpenseView(expenses: $expenses)
            }
        }
    }
    func removeExpense(at offsets: IndexSet) {
        expenses.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}

