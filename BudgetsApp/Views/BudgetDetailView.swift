//
//  BudgetDetailView.swift
//  BudgetsApp
//
//  Created by Marcio Habigzang Brufatto on 11/10/25.
//

import SwiftUI
import CoreData

struct BudgetDetailView: View {
    
    let budgetCategory: BudgetCategory
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @State private var title: String = ""
    @State private var total: String = ""
    @State private var showingErrorAlert = false
    @State private var errorMessage: String = ""
    
    var isFormValid: Bool {
        guard let totalAsDouble = Double(total) else { return false }
        return !title.isEmpty && !total.isEmpty && totalAsDouble > 0
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                VStack(alignment: .leading) {
                    Text(budgetCategory.title ?? "")
                        .font(.largeTitle)
                    HStack {
                        Text("Orçamento:")
                        Text(budgetCategory.total as NSNumber, formatter: NumberFormatter.currency)
                    }.fontWeight(.bold)
                }
            }
            Form {
                Section {
                    TextField("Título", text: $title)
                    TextField("Total", text: $total)
                        .keyboardType(.numbersAndPunctuation)
                } header: {
                    Text("Adicionar uma transação")
                }
                HStack {
                    Spacer()
                    Button("Salvar transação") {
                        saveTransaction()
                    }.disabled(!isFormValid)
                    Spacer()
                }
            }.frame(maxHeight: 250)
                .padding([.bottom], 20)
            VStack {
                BudgetSummaryView(budgetCategory: budgetCategory)
                
                TransactionListView(request: BudgetCategory.transactionsByCategoryRequest(budgetCategory), onDeleteTransaction: deleteTransacrion)
            }
            Spacer()
        }
        .alert("Erro", isPresented: $showingErrorAlert) {
            Button("Ok") {}
        } message: {
            Text(errorMessage)
        }
        .padding()
    }
    
    private func saveTransaction() {
        do {
            let transaction = Transaction(context: viewContext)
            transaction.title = title
            transaction.total = Double(total) ?? 0
            
            budgetCategory.addToTransactions(transaction)
            try viewContext.save()
            title = ""
            total = ""
        } catch {
            showingErrorAlert = true
            errorMessage = "Não foi possível salvar a transação."
        }
    }
    
    private func deleteTransacrion(transaction: Transaction) {
        viewContext.delete(transaction)
        do {
            try viewContext.save()
        } catch {
            showingErrorAlert = true
            errorMessage = "Não foi possível excluir a transação."
        }
        
    }
}

#Preview {
    BudgetDetailView(budgetCategory: BudgetCategory())
}
