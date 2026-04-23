//
//  SideMenuOptions.swift
//  GmailCloneApp
//
//  Created by Magan on 17/04/26.
//
// Enum
enum SideMenuOptions {
    case all
    case saved
    
    var title: String {
        switch self {
        case .all: return "All Matches"
        case .saved: return "Saved Matches"
        }
    }
}
