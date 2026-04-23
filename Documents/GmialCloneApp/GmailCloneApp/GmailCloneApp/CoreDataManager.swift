//
//  Persistence.swift
//  GmailCloneApp
//
//  Created by Magan on 17/04/26.
//
import CoreData

class CoreDataManager {
    static let shared = CoreDataManager()
    
    private let isInMemory: Bool
    
    private init(inMemory: Bool = false) {
        self.isInMemory = inMemory
    }
    
    lazy var container: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "GmailCloneApp")
        
        if isInMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                print("Core Data Error: \(error.localizedDescription)")
            }
        }
        return container
    }()
    
    lazy var context: NSManagedObjectContext = {
        let context = container.viewContext
        context.automaticallyMergesChangesFromParent = true
        context.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        return context
    }()
    
    func fetchData() async -> [SavedMatch] {
        return await context.perform {
            let request: NSFetchRequest<SavedMatch> = SavedMatch.fetchRequest()
            do {
                return try self.context.fetch(request)
            } catch {
                print("Fetching Data Error - \(error.localizedDescription)")
                return []
            }
        }
    }
    
    func createFetchRequest() -> NSFetchRequest<SavedMatch> {
        return SavedMatch.fetchRequest()
    }
    
    func save() {
        Task {
            await context.perform {
                if self.context.hasChanges {
                    do {
                        try self.context.save()
                        print("Data Saved Successfully")
                    } catch {
                        print("Error in saving data: \(error.localizedDescription)")
                    }
                }
            }
        }
    }
}
