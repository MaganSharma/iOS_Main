//
//  SQLiteManager.swift
//  GmailCloneApp
//
//  Created by Magan on 17/04/26.
//

import Foundation
import Foundation
import SQLite3

class SQLiteManager {
    
    static let shared = SQLiteManager() // Singleton
    
    var db: OpaquePointer? // DB pointer
    
    init() {
        openDatabase()
        createTable()
    }
    
    // Open DB
    func openDatabase() {
        let fileURL = FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)
            .first?
            .appendingPathComponent("Matches.sqlite")
        
        if sqlite3_open(fileURL?.path, &db) != SQLITE_OK {
            print("Error opening database")
        }
    }
    
    // Create table
    func createTable() {
        
        let query = """
        CREATE TABLE IF NOT EXISTS SavedMatches (
            id TEXT PRIMARY KEY,
            name TEXT
        );
        """
        
        if sqlite3_exec(db, query, nil, nil, nil) != SQLITE_OK {
            print("Error creating table")
        }
    }
    
    // Save match
    func saveMatch(id: String, name: String) {
        
        let query = "INSERT OR REPLACE INTO SavedMatches (id, name) VALUES (?, ?);"
        
        var statement: OpaquePointer?
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            
            sqlite3_bind_text(statement, 1, (id as NSString).utf8String, -1, nil)
            sqlite3_bind_text(statement, 2, (name as NSString).utf8String, -1, nil)
            
            if sqlite3_step(statement) != SQLITE_DONE {
                print("Error inserting data")
            }
        }
        
        sqlite3_finalize(statement)
    }
    
    // Delete match
    func deleteMatch(id: String) {
        
        let query = "DELETE FROM SavedMatches WHERE id = ?;"
        
        var statement: OpaquePointer?
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            
            sqlite3_bind_text(statement, 1, (id as NSString).utf8String, -1, nil)
            
            if sqlite3_step(statement) != SQLITE_DONE {
                print("Error deleting data")
            }
        }
        
        sqlite3_finalize(statement)
    }
    
    // Fetch all saved IDs
    func getSavedIDs() -> Set<String> {
        
        let query = "SELECT id FROM SavedMatches;"
        var statement: OpaquePointer?
        var result = Set<String>()
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            
            while sqlite3_step(statement) == SQLITE_ROW {
                let id = String(cString: sqlite3_column_text(statement, 0))
                result.insert(id)
            }
        }
        
        sqlite3_finalize(statement)
        return result
    }
    
    // Fetch saved matches
    func getSavedMatches() -> [Venue] {
        
        let query = "SELECT id, name FROM SavedMatches;"
        var statement: OpaquePointer?
        var result: [Venue] = []
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            
            while sqlite3_step(statement) == SQLITE_ROW {
                
                let id = String(cString: sqlite3_column_text(statement, 0))
                let name = String(cString: sqlite3_column_text(statement, 1))
                
                result.append(Venue(id: id, name: name))
            }
        }
        
        sqlite3_finalize(statement)
        return result
    }
}
