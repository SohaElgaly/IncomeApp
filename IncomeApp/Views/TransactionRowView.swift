//
//  TransactionRowView.swift
//  IncomeApp
//
//  Created by Soha Elgaly on 01/12/2025.
//

import SwiftUI
struct TransactionRowView: View {
    let transaction: TransactionModel
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Text(transaction.displayDate)
                    .font(.system(size: 14,weight: .bold))
                Spacer()
            }.padding(.vertical,5)
                .background(Color.lightGrayShade.opacity(0.5))
                .clipShape(RoundedRectangle(cornerRadius: 5))
            HStack {
                Image(systemName: transaction.type == .income ? "arrow.up.forward" : "arrow.down.forward")
                    .font(.system(size: 16,weight: .bold))
                    .foregroundStyle(transaction.type == .income ? .green : .red)
                VStack(alignment: .leading, spacing: 5) {
                    HStack {
                        Text(transaction.title)
                            .font(.system(size: 16,weight: .bold))
                        Spacer()
                        Text(String(transaction.displayAmount))
                            .font(.system(size: 16,weight: .bold))
                    }
                    Text("Completed")
                        .font(.system(size: 16))
                    
                }
            }
        }

    }
}


#Preview {
    TransactionRowView(transaction: TransactionModel(title: "Avocado", amount: 45.60, type: .income, date: Date()))
}
