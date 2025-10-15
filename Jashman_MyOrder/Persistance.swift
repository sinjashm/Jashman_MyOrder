//
//  Persistance.swift
//  Jashman_MyOrder
//
//  Created by Jashman Singh on 14/10/25.
//

import CoreData


struct Persistance{
    let container: NSPersistentContainer
    
    init(inMemory: Bool = false){
        container = NSPersistentContainer(name: "CoffeeEntity")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores(completionHandler: { (description, error) in
            if let error = error {
                print("ERROR LOADING CORE DATA... \(error)")
            } else {
                print("Successfully loaded core data")
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true
    }

        
    }
        

