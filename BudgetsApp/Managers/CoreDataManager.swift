//
//  CoreDataManager.swift
//  BudgetsApp
//
//  Created by Marcio Habigzang Brufatto on 10/10/25.
//

import Foundation
import CoreData

class CoreDataManager {
    
    static var shared = CoreDataManager()
    private var persistentContainer: NSPersistentContainer!
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "BudgetModel")
        persistentContainer.loadPersistentStores { description, error in
            if let error {
                fatalError("Unable to initialize Core Data stack \(error)")
            }
        }
    }
    
    var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }
}
