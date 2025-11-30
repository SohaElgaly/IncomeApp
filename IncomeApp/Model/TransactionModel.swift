//
//  TransactionModel.swift
//  IncomeApp
//
//  Created by Soha Elgaly on 30/11/2025.
//

import Foundation

struct TransactionModel: Identifiable {
    var id = UUID()
    let title : String
    let amount: Double
    let type: TransactionType 
}
