//
//  FoodieApp.swift
//  Foodie
//
//  Created on iOS 15.6+
//

import SwiftUI
import CoreData

@main
struct FoodieApp: App {
    let persistenceController = PersistenceController.shared
    @AppStorage("hasStarted") private var hasStarted = false
    
    var body: some Scene {
        WindowGroup {
            if hasStarted {
                ContentView()
                    .environment(\.managedObjectContext, persistenceController.container.viewContext)
            } else {
                StartView(hasStarted: $hasStarted)
            }
        }
    }
}

