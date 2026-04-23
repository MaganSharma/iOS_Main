//
//  AllMatchView.swift
//  GmailCloneApp
//
//  Created by Magan on 17/04/26.
//

import Foundation
import SwiftUI

struct AllMatchesView: View {
    
    @StateObject var vm = MatchDataViewModel()
    
    var body: some View {
        ZStack {
            List(vm.matches) { venue in
                
                HStack {
                    
                    Text(venue.name) // Venue name
                    
                    Spacer()
                    
                    Button {
                        vm.toggle(venue: venue)
                    } label: {
                        Image(systemName:
                                vm.savedIDs.contains(venue.id)
                              ? "star.fill" : "star"
                        )
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
            .refreshable {
                vm.loadMatches()
            }
            // Loader overlay
            if vm.isLoading {
                ProgressView("Loading...")
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 5)
            }
        }
        .navigationTitle("All Matches")
        .onAppear {
            vm.loadMatches()
        }
    }
}
  
