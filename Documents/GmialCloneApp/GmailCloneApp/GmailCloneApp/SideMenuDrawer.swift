//
//  DrawerView.swift
//  GmailCloneApp
//
//  Created by Magan on 17/04/26.
//

import Foundation
import SwiftUI

struct SideMenuDrawer: View {
    
    @Binding var selectedScreen: SideMenuOptions
    @Binding var showMenu: Bool
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 25) {
            
            // Header
            Text("Menu")
                .font(.largeTitle)
                .bold()
                .padding(.top, 50) // Safe area spacing
            
            Divider()
            
            // All Matches
            drawerItem(icon: "list.bullet", title: "All Matches", screen: .all)
            
            // Saved Matches
            drawerItem(icon: "star.fill", title: "Saved Matches", screen: .saved)
            
            Spacer()
        }
        .padding(.horizontal)
    }
    
    func drawerItem(icon: String, title: String, screen: SideMenuOptions) -> some View {
        Button {
            selectedScreen = screen
            withAnimation {
                showMenu = false
            }
        } label: {
            HStack(spacing: 15) {
                Image(systemName: icon)
                Text(title)
                    .font(.system(size: 18))
            }
        }
        .foregroundStyle(.black)
    }
}
