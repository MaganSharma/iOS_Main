//
//  SavedMatchView.swift
//  GmailCloneApp
//
//  Created by Suraj on 17/04/26.
//

import Foundation
import SwiftUI
import CoreData

struct SavedMatchesView: View {
    
    //    @FetchRequest(
    //        entity: SavedMatch.entity(),
    //        sortDescriptors: []
    //    ) var saved: FetchedResults<SavedMatch>
    ///For core data purpose
    @State private var saved: [Venue] = []
    @State private var isLoading = true
        
    var body: some View {
        ZStack {
            if saved.isEmpty {
                VStack(spacing: 10) {
                    Image(systemName: "star.slash")
                        .font(.largeTitle)
                    Text("No Data Available")
                        .foregroundColor(.secondary)
                }
            }else {
                List {
                    ForEach(saved) { item in
                        
                        HStack {
                            Text(item.name)
                            
                            Spacer()
                            
                            Button {
                                SQLiteManager.shared.deleteMatch(id: item.id)
                                loadData()
                            } label: {
                                Image(systemName: "star.fill")
                                    .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
        }
        .navigationTitle("Saved Matches")
        .onAppear {
            loadData()
        }
    }
    
    func loadData() {
        isLoading = true
        saved = SQLiteManager.shared.getSavedMatches()
        isLoading = false
    }
}
