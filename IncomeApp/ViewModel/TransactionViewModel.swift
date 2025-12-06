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
    @Published var transactionToBeEdit: TransactionModel?
    @Published var transactions: [TransactionModel] =
    [
        TransactionModel(title: "Apple", amount: 15.5, type: .expense, date: Date()),
        TransactionModel(title: "Banana", amount: 50.5, type: .income, date: Date())
        
    ]
    
    var totalIncome: Float {
            transactions
                .filter { $0.type == .income }
                .reduce(0) { $0 + $1.amount }
        }

        var totalExpense: Float {
            transactions
                .filter { $0.type == .expense }
                .reduce(0) { $0 + $1.amount }
            
        }

        var balance: Float {
            totalIncome - totalExpense
        }
    
    func editTransaction() {
        guard transactionTitle.count >= 2 else {
            alertTitle = "Invalid Title"
            alertMessage = "Title must be at least 2 characters long."
            showAlert = true
            transactionTitle = ""
            amount = 0.00
            return
        }
        let transaction = TransactionModel(title: transactionTitle, amount: Float(amount), type: selectedType, date: Date())
        
        
        if let transactionToBeEdit = transactionToBeEdit {
            guard let indexOfTransaction = transactions.firstIndex(of: transactionToBeEdit) else {
                alertTitle = "Something went wrong"
                alertMessage = "cannot update this transaction right now."
                showAlert = true
                return
            }
            transactions[indexOfTransaction] = transaction
        } else {
            transactions.append(transaction)
        }
        transactionTitle = ""
        amount = 0.00
    }
    func deleteObject(offset: IndexSet) {
        transactions.remove(atOffsets: offset)
    }
}
