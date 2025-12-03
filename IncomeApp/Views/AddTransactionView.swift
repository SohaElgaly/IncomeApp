//
//  AddTransactionView.swift
//  IncomeApp
//
//  Created by Soha Elgaly on 02/12/2025.
//

import SwiftUI

struct AddTransactionView: View {
    var transaction : TransactionModel? 
    @ObservedObject var vm : TransactionViewModel
    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack {
            
            TextField("0.00", value: $vm.amount, formatter: vm.numberFormatter)
                .font(.system(size: 60,weight: .thin))
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
            Divider()
                .padding(.horizontal,30)
            Picker("Choose Type", selection: $vm.selectedType) {
                ForEach(TransactionType.allCases, id: \.self) { transaction in
                    Text(transaction.title)
                        .tag(transaction)
                }
            }
            TextField("Title", text: $vm.transactionTitle)
                .font(.system(size: 15))
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 30)
                .padding(.top)
            
            Button {
                guard vm.transactionTitle.count >= 2 else {
                    vm.alertTitle = "Invalid Title"
                    vm.alertMessage = "Title must be at least 2 characters long."
                    vm.showAlert = true
                    vm.transactionTitle = ""
                    vm.amount = 0.00
                    return
                }
                let transaction = TransactionModel(title: vm.transactionTitle, amount: Float(vm.amount), type: vm.selectedType, date: Date())
                
                
                if let transactionToBeEdit = vm.transactionToBeEdit {
                    guard let indexOfTransaction = vm.transactions.firstIndex(of: transactionToBeEdit) else {
                        vm.alertTitle = "Something went wrong"
                        vm.alertMessage = "cannot update this transaction right now."
                        vm.showAlert = true
                        return
                    }
                    vm.transactions[indexOfTransaction] = transaction
                } else {
                    vm.transactions.append(transaction)
                }
                vm.transactionTitle = ""
                vm.amount = 0.00
                dismiss()
            } label: {
                Text(vm.transactionToBeEdit == nil ? "Create" : "Update" )
                    .font(.system(size: 15,weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.primaryLightGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
            }.padding(.top)
            .padding(.horizontal, 30)

                Spacer()
            
        }
        .onAppear(perform: {
            if let transaction = transaction {
                vm.amount = Double(transaction.amount)
                vm.transactionTitle = transaction.title
                vm.selectedType = transaction.type
            }
        })
        .padding(.top)
        .alert(vm.alertTitle, isPresented: $vm.showAlert) {
            Button("OK") {
                
            }
        } message: {
            Text(vm.alertMessage)
        }

    }
}

#Preview {
    AddTransactionView(vm: TransactionViewModel())
}
