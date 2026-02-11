//
//  ContentView.swift
//  Foodie
//
//  Main tab view
//

import SwiftUI
import CoreData

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ExploreView()
                .tabItem {
                    Label("Explore", systemImage: "square.grid.2x2")
                        .font(.monospacedBody)
                }
                .tag(0)
            
            FridgeView()
                .tabItem {
                    Label("Fridge", systemImage: "refrigerator")
                        .font(.monospacedBody)
                }
                .tag(1)
            
            SavedRecipesView()
                .tabItem {
                    Label("Saved", systemImage: "bookmark.fill")
                        .font(.monospacedBody)
                }
                .tag(2)
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.circle")
                        .font(.monospacedBody)
                }
                .tag(3)
        }
        .accentColor(.orange)
        .appBackground()
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}

