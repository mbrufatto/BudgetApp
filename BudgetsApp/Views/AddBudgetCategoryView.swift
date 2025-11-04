//
//  AddBudgetCategoryView.swift
//  BudgetsApp
//
//  Created by Marcio Habigzang Brufatto on 10/10/25.
//

import SwiftUI
import CoreData

struct AddBudgetCategoryView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var title: String = ""
    @State private var total: Double = 100
    @State private var messages: [String] = []
    @State private var showingErrorAlert = false
    @State private var errorMessage: String = ""
    
    private var budgetCategory: BudgetCategory?
    
    init(budgetCategory: BudgetCategory? = nil) {
        self.budgetCategory = budgetCategory
    }
    
    var isFormValid: Bool {
        
        messages.removeAll()
        
        if title.isEmpty {
            messages.append("O Título é obrigatório")
        }
        
        if total <= 0 {
            messages.append("O total deve ser maior que 1")
        }
        
        return messages.count == 0
    }
    
    private func saveOrUpdate() {
        if let budgetCategory {
            let budget = BudgetCategory.byId(budgetCategory.objectID)
            budget.title = title
            budget.total = total
        } else {
            let budgetCategory = BudgetCategory(context: viewContext)
            budgetCategory.title = title
            budgetCategory.total = total
        }
        
        do {
            try viewContext.save()
            dismiss()
        } catch {
            showingErrorAlert = true
            if budgetCategory != nil {
                errorMessage = "Não foi possível atualizar a categoria"
            } else {
                errorMessage = "Não foi possível salvar a categoria"
            }
            
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Título", text: $title)
                Slider(value: $total, in: 0...500, step: 50) {
                    Text("Total")
                } minimumValueLabel: {
                    Text("R$0,00")
                } maximumValueLabel: {
                    Text("R$500,00")
                }
                Text(total as NSNumber, formatter: NumberFormatter.currency)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                ForEach(messages, id:\.self) { message in
                    Text(message)
                        .font(.caption)
                        .foregroundColor(.red)
                }
                
            }.onAppear {
                if let budgetCategory {
                    title = budgetCategory.title ?? ""
                    total = budgetCategory.total
                }
            }
            .alert("Erro", isPresented: $showingErrorAlert) {
                Button("Ok") {}
            } message: {
                Text(errorMessage)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Salvar") {
                        if isFormValid {
                            saveOrUpdate()
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    AddBudgetCategoryView()
}
