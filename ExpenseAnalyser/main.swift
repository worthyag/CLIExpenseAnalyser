//import Foundation
//
//print("Hello, World!")

var incomes : [Income] = []
var expenses : [Expense] = []

enum Category: String {
    case food
    case travel
    case beauty
}


protocol Transaction {
    var amount: Double { get set }
    var description: String { get set }
    var category: Category { get set }
}


struct Income: Transaction {
    var amount: Double
    var description: String
    var category: Category
    var type: String = "income"
}

struct Expense: Transaction {
    var amount: Double
    var description: String
    var category: Category
    var type: String = "expense"
}

var income1 = Income(amount: 23.45, description: "Book sale", category: Category.beauty)
var income2 = Income(amount: 2781.23, description: "Salary", category: Category.beauty)
var expense1 = Expense(amount: 2.89, description: "Daily commute", category: Category.travel)
var expense2 = Expense(amount: 11.67, description: "McDonalds", category: Category.food)

print(income1)
print(income2)
print(expense1)
print(expense2)

