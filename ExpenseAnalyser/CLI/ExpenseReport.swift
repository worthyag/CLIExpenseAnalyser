//
//  DataActions.swift
//  MyTool
//  Formatting and displaying results
//  Created by Worthy on 08/12/2026.
//

import Foundation

// Return (income: 0.0, expense: 0.0, net: 0.0) when empty
private func getSpendingDetails(incomes: [Income], expenses: [Expense])
-> (income: Double, expense: Double, net: Double) {
    let income: Double = totalIncome(incomes: incomes)
    let expense: Double = totalExpense(expenses: expenses)
    let net: Double = netBalance(income: income, expense: expense)
    
    return (income, expense, net)
}

private func getSpendPerCategory(expenses: [Expense]) -> String {
    guard !expenses.isEmpty else {
        return " No recorded expenses."
    }
    
    return totalExpensePerCategory(expenses: expenses)
        .sorted { $0.value > $1.value }
        .map { category, amount in
        let paddedName = category.label.padding(toLength: 11, withPad: " ", startingAt: 0)
        let formattedAmount = String(format: "%.2f", amount)
        return "\(paddedName):  £\(formattedAmount)"
    }
    .joined(separator: "\n   ")
}

// Handles empty incomes and expenses.
func spendingSummary(incomes: [Income], expenses: [Expense]) -> Void {
    let summary = getSpendingDetails(incomes: incomes, expenses: expenses)
    let categorySpend = getSpendPerCategory(expenses: expenses)
    
    print(
    """
         FINANCIAL SUMMARY
    ============================
       Income     :  £\(String(format: "%.2f", summary.income))
       Expenditure:  £\(String(format: "%.2f", summary.expense))
       Net balance:  £\(String(format: "%.2f", summary.net))

       EXPENDITURE BY CATEGORY
    =============================
       \(categorySpend)\n
    """
    )
}
