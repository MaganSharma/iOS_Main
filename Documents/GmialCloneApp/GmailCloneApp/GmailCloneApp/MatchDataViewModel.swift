//
//  DataViewModel.swift
//  GmailCloneApp
//
//  Created by Suraj on 17/04/26.
//

import Foundation
import SwiftUI
import CoreData

class MatchDataViewModel: ObservableObject {
    
    @Published var matches: [Venue] = [] // API data
    @Published var isLoading = false
    @Published var savedIDs: Set<String> = []

    // Load API
    func loadMatches() {
        isLoading = true
        APIService.shared.fetchVenues { [weak self]  venues in
            self?.matches = venues
            self?.isLoading = false
            self?.savedIDs = SQLiteManager.shared.getSavedIDs()
        }
    }
    
    // Check if saved in core data
    func isSaved(id: String, context: NSManagedObjectContext) -> Bool {
        let request: NSFetchRequest<SavedMatch> = SavedMatch.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)
        
        let result = try? context.fetch(request)
        return !(result?.isEmpty ?? true)
    }
    
    func toggle(venue: Venue) {
        if savedIDs.contains(venue.id) {
            SQLiteManager.shared.deleteMatch(id: venue.id)
        } else {
            SQLiteManager.shared.saveMatch(id: venue.id, name: venue.name)
        }
        
        // Refresh saved IDs
        savedIDs = SQLiteManager.shared.getSavedIDs()
    }
    
    // Save
    private func save(venue: Venue, context: NSManagedObjectContext) {
        let item = SavedMatch(context: context)
        item.id = venue.id
        item.name = venue.name
        CoreDataManager.shared.save()
    }
    
    // Delete
    private func delete(venue: Venue, context: NSManagedObjectContext) {
        let request: NSFetchRequest<SavedMatch> = SavedMatch.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", venue.id)
        
        if let results = try? context.fetch(request) {
            for item in results {
                context.delete(item)
            }
        }
        CoreDataManager.shared.save()
    }
}
