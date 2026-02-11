//
//  RecipeDetailView.swift
//  Foodie
//
//  Recipe detail screen
//

import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe
    @StateObject private var viewModel: RecipeDetailViewModel
    @State private var showCookingMode = false
    
    init(recipe: Recipe) {
        self.recipe = recipe
        _viewModel = StateObject(wrappedValue: RecipeDetailViewModel(recipe: recipe))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Image
                ZStack {
                    RoundedRectangle(cornerRadius: 0)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 250)
                    
                    Image(systemName: "photo")
                        .font(.system(size: 60))
                        .foregroundColor(.gray)
                }
                
                VStack(alignment: .leading, spacing: 16) {
                    // Title and favorite
                    HStack {
                        Text(recipe.title)
                            .font(.monospacedTitle)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Button(action: {
                            viewModel.toggleSave()
                        }) {
                            Image(systemName: viewModel.isSaved ? "heart.fill" : "heart")
                                .font(.monospacedTitle2)
                                .foregroundColor(.orange)
                        }
                    }
                    
                    // Meta info
                    HStack(spacing: 20) {
                        Label("\(recipe.totalTimeMinutes) min", systemImage: "clock")
                        Label(recipe.difficulty, systemImage: "chart.bar")
                        Label("\(recipe.steps.count) steps", systemImage: "list.number")
                    }
                    .font(.monospacedSubheadline)
                    .foregroundColor(.secondary)
                    
                    Divider()
                    
                    // Description
                    Text("Description")
                        .font(.monospacedHeadline)
                    
                    Text(recipe.description)
                        .font(.monospacedBody)
                        .foregroundColor(.secondary)
                    
                    Divider()
                    
                    // Ingredients
                    Text("Required Ingredients")
                        .font(.monospacedHeadline)
                    
                    ForEach(recipe.requiredIngredients, id: \.self) { ingredient in
                        HStack {
                            Image(systemName: "circle.fill")
                                .font(.system(size: 6))
                                .foregroundColor(.orange)
                            Text(ingredient)
                                .font(.monospacedBody)
                        }
                    }
                    
                    Spacer(minLength: 20)
                    
                    // Start button
                    Button(action: {
                        showCookingMode = true
                    }) {
                        Text("Start Cooking")
                            .font(.monospacedHeadline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .cornerRadius(16)
                    }
                }
                .padding()
            }
        }
        .appBackground()
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $showCookingMode) {
            CookingModeView(recipe: recipe)
        }
    }
}

#Preview {
    NavigationView {
        RecipeDetailView(recipe: SampleDataLoader.shared.recipes[0])
    }
}

