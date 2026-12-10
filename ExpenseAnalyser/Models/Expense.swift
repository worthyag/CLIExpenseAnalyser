//
//  Expense.swift
//  MyTool
//
//  Created by Worthy on 09/12/2026.
//

struct Expense: Transaction {
    var amount: Double
    var description: String
    var category: Category
    let type: String = "expense"
}
