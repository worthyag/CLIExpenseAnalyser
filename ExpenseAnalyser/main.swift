//import Foundation
//
//print("Hello, World!")

var incomes : [Income] = []
var expenses : [Expense] = []

var income1 = Income(amount: 23.45, description: "Book sale", category: Category.beauty)
var income2 = Income(amount: 2781.23, description: "Salary", category: Category.beauty)
var expense1 = Expense(amount: 2.89, description: "Daily commute", category: Category.travel)
var expense2 = Expense(amount: 11.67, description: "McDonalds", category: Category.food)

incomes.append(contentsOf: [income1, income2])
expenses.append(contentsOf: [expense1, expense2])

print(incomes)
print(expenses)
