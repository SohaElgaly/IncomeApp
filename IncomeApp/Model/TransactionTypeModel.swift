//
//  TransactionTypeModel.swift
//  IncomeApp
//
//  Created by Soha Elgaly on 30/11/2025.
//

import Foundation

enum TransactionType: String ,CaseIterable {
    case income, expense
    
    
    var title: String {
        switch self {
        case .income:
            return "Income"
        case .expense:
            return "Expense"
        }
    }
}
