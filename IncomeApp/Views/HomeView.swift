//
//  HomeView.swift
//  IncomeApp
//
//  Created by Soha Elgaly on 30/11/2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject var vm = TransactionViewModel()
    
    fileprivate func FloatingButton() -> some View {
        VStack {
            Spacer()
            NavigationLink {
                AddTransactionView(vm: vm)
            } label: {
                Text("+")
                    .font(.largeTitle)
                    .frame(width: 70,height: 70)
                    .foregroundStyle(.white)
                    
            }
            .background(Color.primaryLightGreen)
            .clipShape(Circle())
        }.padding(.bottom, -5)
    }
    
    fileprivate func BalanceView() -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.primaryLightGreen)
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading) {
                        Text("BALANCE")
                            .font(.caption)
                            .foregroundStyle(.white)
                        Text(vm.balance.formatted(.currency(code: "EGP")))
                            .font(.system(size: 42,weight: .light))
                            .foregroundStyle(vm.balance >= 0 ? .black : Color.primaryRed )
                    }
                    Spacer()
                }.padding(.top)
               
                HStack(spacing: 25) {
                    VStack(alignment: .leading)  {
                        Text("Expense")
                            .font(.system(size: 16,weight: .semibold))
                            .foregroundStyle(.white)
                        Text(vm.totalExpense.formatted(.currency(code: "EGP")))
                            .font(.system(size: 16,weight: .regular))
                            .foregroundStyle(.black)
                    }
                    VStack(alignment: .leading) {
                        Text("Income")
                            .font(.system(size: 16,weight: .semibold))
                            .foregroundStyle(.white)
                        Text(vm.totalIncome.formatted(.currency(code: "EGP")))
                            .font(.system(size: 16,weight: .regular))
                            .foregroundStyle(.black)
                    }
                }
                Spacer()
            }.padding(.horizontal)
            
        }.shadow(color: Color.black.opacity(0.3),
                 radius: 10,
                 x: 0,
                 y: 5)
        .frame(height: 150)
        .padding(.horizontal)
    }
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    BalanceView()
                    List {
                        ForEach(vm.transactions) { transaction in
                            Button {
                                vm.transactionToBeEdit = transaction
                           
                            } label: {
                                TransactionRowView(transaction: transaction)
                                    .listRowSeparator(.hidden)
                            }.foregroundStyle(.black)

                        }.onDelete(perform: vm.deleteObject)
                    }
                    .scrollContentBackground(.hidden)
                    
                }
                
                FloatingButton()
            }
            
            .navigationTitle("Income")
            .navigationDestination(item: $vm.transactionToBeEdit, destination: { transaction in
                AddTransactionView(transaction: transaction, vm: vm)
            })
            .navigationDestination(isPresented: $vm.showAddTransactionView, destination: {
                AddTransactionView(vm: vm)
            })
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        
                    } label: {
                        Image(systemName: "gearshape.fill")
                    }

                }
            }
        }
  
    }
}

#Preview {
    HomeView()
}


