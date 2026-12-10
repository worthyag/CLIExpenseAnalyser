//
//  FinancialCalculations.swift
//  MyTool
//  Calculations and summaries
//  Created by Worthy on 08/12/2026.
//

func isAmountValid(amount: Double) -> Bool {
    return amount >= 0
}

// Returns 0.0 when empty
func totalIncome(incomes: [Income]) -> Double {
    var totalIncome: Double = 0
    
    for income in incomes {
        if !isAmountValid(amount: income.amount) {
            continue
        }
        totalIncome += income.amount
        
    }
    
    return totalIncome
}

// Returns 0.0 when empty
func totalExpense(expenses: [Expense]) -> Double {
    var totalExpense: Double = 0
    
    for expense in expenses {
        if !isAmountValid(amount: expense.amount) {
            continue
        }
        totalExpense += expense.amount
    }
    
    return totalExpense
}

func netBalance(income: Double, expense: Double) -> Double {
    guard isAmountValid(amount: income) && isAmountValid(amount: expense) else {
        print("Invalid amount detected...\nCalculation failed.")
        return 0.0
    }
    return income - expense
}

// Returns [:] when empty
func totalExpensePerCategory(expenses: [Expense]) -> [Category: Double] {
    var totalExpenses: [Category:Double] = [:]
    
    for expense in expenses {
        if !isAmountValid(amount: expense.amount) {
            continue
        }
        totalExpenses[expense.category, default: 0] += expense.amount
    }
    
    return totalExpenses
}

// Returns [] when empty
func filterTransactionByCategory(category: String, transactions: [Transaction]) -> [Transaction] {
    return transactions.filter { $0.category.label == category }
}

// Returns [] when empty
func filterTransactionByManyCategories(categories: [String], transactions: [Transaction]) -> [Transaction] {
    var filtered: [Transaction] = []
    
    for category in categories {
        filtered.append(contentsOf:
            transactions.filter { $0.category.label == category}
        )
    }
    return filtered
}

// Returns nil when empty
func getLargestTransaction(transactions: [Transaction]) -> Transaction? {
    guard let largest = expenses.max(by: { $0.amount < $1.amount }),
            isAmountValid(amount: largest.amount) else {
        return nil
    }
    
    return largest
}

