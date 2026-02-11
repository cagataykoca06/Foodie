//
//  SavedRecipesView.swift
//  Foodie
//
//  Saved recipes screen
//

import SwiftUI
import CoreData

struct SavedRecipesView: View {
    @StateObject private var viewModel = SavedRecipesViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.savedRecipes) { recipe in
                        NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
                            RecipeRow(recipe: recipe)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Saved Recipes")
            .font(.monospacedHeadline)
            .appBackground()
            .overlay(
                Group {
                    if viewModel.savedRecipes.isEmpty {
                        VStack {
                            Image(systemName: "bookmark")
                                .font(.system(size: 60))
                                .foregroundColor(.gray)
                            Text("No saved recipes")
                                .font(.monospacedHeadline)
                                .foregroundColor(.secondary)
                                .padding(.top)
                            Text("Tap the heart icon on any recipe to save it")
                                .font(.monospacedSubheadline)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                                .padding(.top, 4)
                        }
                    }
                }
            )
            .onAppear {
                viewModel.loadSavedRecipes()
            }
        }
    }
}

#Preview {
    SavedRecipesView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}

