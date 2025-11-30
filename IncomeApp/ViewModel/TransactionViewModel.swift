//
//  TransactionViewModel.swift
//  IncomeApp
//
//  Created by Soha Elgaly on 30/11/2025.
//

import Foundation
import Combine

class TransactionViewModel : ObservableObject {
    
    @Published var transactions: [TransactionModel] = [TransactionModel(title: "Apple", amount: 15.45, type: .expense)]
}
