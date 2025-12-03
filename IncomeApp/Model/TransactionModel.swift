//
//  TransactionModel.swift
//  IncomeApp
//
//  Created by Soha Elgaly on 30/11/2025.
//

import Foundation

struct TransactionModel: Identifiable , Hashable {
    var id = UUID()
    let title : String
    let amount: Float
    let type: TransactionType
    let date: Date
    var displayDate: String {
        date.formatted(date: .numeric, time: .omitted)
    }
    var displayAmount: String {
        let formattedNumber = NumberFormatter()
        formattedNumber.numberStyle = .currency
        formattedNumber.maximumFractionDigits = 2
        return formattedNumber.string(from: amount as NSNumber) ?? "EGP 0.00"
    }
}
