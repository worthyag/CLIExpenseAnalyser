//import Foundation
// Coordinates the application
//print("Hello, World!")

var incomes : [Income] = []
var expenses : [Expense] = []

var income1 = Income(amount: 23.45, description: "Book sale", category: Category.beauty)
var income2 = Income(amount: 2781.23, description: "Salary", category: Category.beauty)
var expense1 = Expense(amount: 2.89, description: "Daily commute", category: Category.travel)
var expense2 = Expense(amount: 11.67, description: "McDonalds", category: Category.food)
var expense3 = Expense(amount: 2.89, description: "Daily commute", category: Category.travel)
var expense4 = Expense(amount: 52.34, description: "Face Cream", category: Category.beauty)

incomes.append(contentsOf: [income1, income2])
expenses.append(contentsOf: [expense1, expense2, expense3, expense4])


spendingSummary(incomes: incomes, expenses: expenses)

//print(income1.category.rawValue)
//print(income1.category.label)

//incomes = []
//expenses = []
//spendingSummary(incomes: incomes, expenses: expenses)


//print(filterTransactionByCategory(category: Category.beauty, transactions: expenses), terminator: "\n\n")
//print(filterTransactionByCategory(category: "Food", transactions: incomes), terminator: "\n\n")
//print(filterTransactionByCategory(category: "Beauty", transactions: expenses), terminator: "\n\n")
//print(filterTransactionByCategory(category: "Travel", transactions: expenses), terminator: "\n\n")
print(filterTransactionByManyCategories(categories: [Category.travel, Category.food], transactions: expenses), terminator: "\n\n")

//print("Result: ", getLargestTransaction(transactions: expenses) ?? "")


//let a: [Expense] = [
//    Expense(amount: -11.67, description: "McDonalds", category: Category.food),
//    Expense(amount: -11.67, description: "McDonalds", category: Category.food)
//]
//let b: [Income] = [
//    Income(amount: 23.45, description: "Book sale", category: Category.beauty),
//    Income(amount: -23.45, description: "Book sale", category: Category.beauty),
//    Income(amount: 23.45, description: "Book sale", category: Category.beauty)
//]

//print("Result: ", getLargestTransaction(transactions: a) ?? "n/a")



//print(totalIncome(incomes: b), terminator: "\n\n")
//print(totalExpense(expenses: a), terminator: "\n\n")

//spendingSummary(incomes: b,expenses: a)
//print(netBalance(income: -20, expense: -10), terminator: "\n\n")

//print(totalExpensePerCategory(expenses: a))
