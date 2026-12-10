//
//  TransactionCategory.swift
//  MyTool
//
//  Created by Worthy on 09/12/2026.
//
import Foundation

enum Category: String {
    case food
    case travel
    case beauty
    
    var label: String {
        rawValue.capitalized
    }
}
