//
//  ContentView.swift
//  BudgetsApp
//
//  Created by Marcio Habigzang Brufatto on 10/10/25.
//

import SwiftUI
import CoreData

enum SheetAction: Identifiable {
    case add
    case edit(BudgetCategory)
    
    var id: Int {
        switch self {
        case .add:
            return 1
        case .edit(_):
            return 2
        }
    }
}

struct ContentView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(fetchRequest: BudgetCategory.all) var budgetCategoryResults
    @State private var sheetAction: SheetAction?
    @State private var showingErrorAlert = false
    @State private var errorMessage: String = ""
    
    private var total: Double {
        budgetCategoryResults.reduce(0) { result, budgetCategory in
            return result + budgetCategory.total
        }
    }
    
    private func deleteBudgetCategory(_ budgetCategory: BudgetCategory) {
        viewContext.delete(budgetCategory)
        do {
            try viewContext.save()
        } catch {
            showingErrorAlert = true
            errorMessage = "Não foi possível excluir a categoria de orçamento."
        }
    }
    
    private func editBudgetCategory(_ budgetCategory: BudgetCategory) {
        sheetAction = .edit(budgetCategory)
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                if !budgetCategoryResults.isEmpty {
                    HStack {
                        Text("Total do Orçamento - ")
                        Text(total as NSNumber, formatter: NumberFormatter.currency)
                    }
                }
                BudgetListView(budgetCategoryResults: budgetCategoryResults,
                               onDeleteBudgetCategory: deleteBudgetCategory,
                               onEditBudgetCategory: editBudgetCategory)
            }.sheet(item: $sheetAction, content: { sheetAction in
                switch sheetAction {
                case .add:
                    AddBudgetCategoryView()
                case .edit(let budgetCategory):
                    AddBudgetCategoryView(budgetCategory: budgetCategory)
                }
            })
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Adicionar Categoria") {
                        sheetAction = .add
                    }
                }
            }
            .alert("Erro", isPresented: $showingErrorAlert) {
                Button("OK") {}
            } message: {
                Text(errorMessage)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView().environment(\.managedObjectContext, CoreDataManager.shared.viewContext)
}
