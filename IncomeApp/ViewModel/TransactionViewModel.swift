//
//  TransactionViewModel.swift
//  IncomeApp
//
//  Created by Soha Elgaly on 30/11/2025.
//

import Foundation
import Combine
import SwiftUI

class TransactionViewModel : ObservableObject {
    @Published var amount = 0.00
    var numberFormatter: NumberFormatter {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .currency
        return numberFormatter
    }
    @Published var selectedType: TransactionType = .expense
    @Published var transactionTitle = ""
    @Published var alertTitle = ""
    @Published var alertMessage = ""
    @Published var showAlert = false
    @Published var showAddTransactionView = false
    @Published var transactions: [TransactionModel] =
    [
        TransactionModel(title: "Apple", amount: 15.5, type: .expense, date: Date()),
        TransactionModel(title: "Banana", amount: 50.5, type: .income, date: Date()),
        TransactionModel(title: "Oranges", amount: 100, type: .income, date: Date()),
        TransactionModel(title: "Kiwis", amount: 500, type: .expense, date: Date()),
        TransactionModel(title: "Avocado", amount: 45.60, type: .income, date: Date()),
        TransactionModel(title: "Lemon", amount: 10.5, type: .expense, date: Date()),
        TransactionModel(title: "Apple", amount: 15.5, type: .expense, date: Date()),
        TransactionModel(title: "Banana", amount: 50.5, type: .income, date: Date()),
        TransactionModel(title: "Oranges", amount: 100, type: .income, date: Date()),
        TransactionModel(title: "Kiwis", amount: 500, type: .expense, date: Date()),
        TransactionModel(title: "Avocado", amount: 45.60, type: .income, date: Date()),
        TransactionModel(title: "Lemon", amount: 10.5, type: .expense, date: Date())
    ]
    
    func deleteObject(offset: IndexSet) {
        transactions.remove(atOffsets: offset)
    }
}
