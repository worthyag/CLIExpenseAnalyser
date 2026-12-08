//
//  Data.swift
//  MyTool
//
//  Created by Worthy on 08/12/2026.
//

enum Category: String {
    case food
    case travel
    case beauty
}

protocol Transaction {
    var amount: Double { get set }
    var description: String { get set }
    var category: Category { get set }
    var type: String { get }
}

struct Income: Transaction {
    var amount: Double
    var description: String
    var category: Category
    let type: String = "income"
}

struct Expense: Transaction {
    var amount: Double
    var description: String
    var category: Category
    let type: String = "expense"
}
