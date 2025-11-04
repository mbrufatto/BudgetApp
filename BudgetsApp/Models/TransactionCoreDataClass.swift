//
//  TransactionCoreDataClass.swift
//  BudgetsApp
//
//  Created by Marcio Habigzang Brufatto on 11/10/25.
//

import Foundation
import CoreData

@objc(Transaction)
public class Transaction: NSManagedObject {
    
    public override func awakeFromInsert() {
        self.dateCreated = Date()
    }
}
