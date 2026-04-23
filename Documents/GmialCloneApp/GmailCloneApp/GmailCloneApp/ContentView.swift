//
//  ContentView.swift
//  GmailCloneApp
//
//  Created by Magan on 17/04/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    
    @State private var showSideMenu = false
    @State private var offset: CGFloat = 0 // Drag offset
    @State private var selectedScreen: SideMenuOptions = .all
    
    let menuWidth: CGFloat = UIScreen.main.bounds.width * 0.75 // 75% width
    
    var body: some View {
        
        ZStack {
            
            // Main Content
            NavigationView {
                Group {
                    switch selectedScreen {
                    case .all:
                        AllMatchesView()
                    case .saved:
                        SavedMatchesView()
                    }
                }
                .navigationTitle(selectedScreen.title)
                .navigationBarItems(leading:
                                        Button {
                    toggleMenu()
                } label: {
                    Image(systemName: "line.3.horizontal")
                }
                )
            }
            
            // Overlay
            if showSideMenu {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        closeMenu()
                    }
            }
            
            // Drawer
            HStack {
                SideMenuDrawer(selectedScreen: $selectedScreen, showMenu: $showSideMenu)
                    .frame(width: menuWidth)
                    .background(Color.white)
                    .offset(x: showSideMenu ? offset : -menuWidth + offset)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                if value.translation.width > 0 {
                                    offset = value.translation.width
                                }
                            }
                            .onEnded { value in
                                if value.translation.width > 100 {
                                    closeMenu()
                                } else {
                                    offset = 0
                                }
                            }
                    )
                
                Spacer()
            }
        }
    }
    
    // Open/Close hlper
    func toggleMenu() {
        withAnimation(.easeInOut) {
            showSideMenu.toggle()
            offset = 0
        }
    }
    
    func closeMenu() {
        withAnimation(.easeInOut) {
            showSideMenu = false
            offset = 0
        }
    }
}


