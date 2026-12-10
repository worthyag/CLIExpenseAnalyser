//
//  Data.swift
//  MyTool
// Transaction data model: Amount, description, category and type
//  Created by Worthy on 08/12/2026.
//

protocol Transaction {
    var amount: Double { get set }
    var description: String { get set }
    var category: Category { get set }
    var type: String { get }
}




