//
//  BudgetsAppApp.swift
//  BudgetsApp
//
//  Created by Marcio Habigzang Brufatto on 10/10/25.
//

import SwiftUI

@main
struct BudgetsAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView().environment(\.managedObjectContext, CoreDataManager.shared.viewContext)
        }
    }
}
