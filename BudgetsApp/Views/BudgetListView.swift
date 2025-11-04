//
//  BudgetListView.swift
//  BudgetsApp
//
//  Created by Marcio Habigzang Brufatto on 10/10/25.
//

import SwiftUI

struct BudgetListView: View {
    
    let budgetCategoryResults: FetchedResults<BudgetCategory>
    let onDeleteBudgetCategory: (BudgetCategory) -> Void
    let onEditBudgetCategory: (BudgetCategory) -> Void
    
    var body: some View {
        if !budgetCategoryResults.isEmpty {
            List {
                ForEach(budgetCategoryResults) { budgetCategory in
                    NavigationLink(value: budgetCategory) {
                        HStack {
                            Text(budgetCategory.title ?? "")
                            Spacer()
                            VStack(alignment: .trailing, spacing: 10) {
                                Text(budgetCategory.total as NSNumber, formatter: NumberFormatter.currency)
                                Text("\(budgetCategory.overSpent ? "Gasto excessivo" : "Restante") \(Text(budgetCategory.remainingBudgetTotal as NSNumber, formatter: NumberFormatter.currency))")
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                                    .fontWeight(.bold)
                                    .foregroundColor(budgetCategory.overSpent ? .red : .green)
                            }
                        }
                        .contentShape(Rectangle())
                        .simultaneousGesture(
                            LongPressGesture().onEnded { _ in
                                onEditBudgetCategory(budgetCategory)
                            }
                        )
                    }
                }.onDelete { indexSet in
                    indexSet.map { budgetCategoryResults[$0] }.forEach(onDeleteBudgetCategory)
                }
            }.listStyle(.plain)
                .navigationDestination(for: BudgetCategory.self) { budgetCategory in
                    BudgetDetailView(budgetCategory: budgetCategory)
                    
                }
        } else {
            Text("Não existe categorias cadastradas.")
                .frame(maxWidth: .infinity, alignment: .center)
            Spacer()
        }
    }
}

