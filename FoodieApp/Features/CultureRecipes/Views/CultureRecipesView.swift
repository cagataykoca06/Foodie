//
//  CultureRecipesView.swift
//  Foodie
//
//  Recipes list for a specific culture
//

import SwiftUI

struct CultureRecipesView: View {
    let culture: Culture
    @StateObject private var viewModel: CultureRecipesViewModel
    
    init(culture: Culture) {
        self.culture = culture
        _viewModel = StateObject(wrappedValue: CultureRecipesViewModel(cultureId: culture.id))
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.recipes) { recipe in
                    NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
                        RecipeRow(recipe: recipe)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding()
        }
        .navigationTitle(culture.name)
        .font(.monospacedHeadline)
        .appBackground()
        .navigationBarTitleDisplayMode(.large)
    }
}

struct RecipeRow: View {
    let recipe: Recipe
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 100, height: 100)
                
                Image(systemName: "photo")
                    .font(.system(size: 30))
                    .foregroundColor(.gray)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(recipe.title)
                    .font(.monospacedHeadline)
                    .foregroundColor(.primary)
                
                Text(recipe.description)
                    .font(.monospacedSubheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                HStack {
                    Label("\(recipe.totalTimeMinutes) min", systemImage: "clock")
                        .font(.monospacedCaption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(recipe.difficulty)
                        .font(.monospacedCaption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.orange.opacity(0.2))
                        .foregroundColor(.orange)
                        .cornerRadius(8)
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    NavigationView {
        CultureRecipesView(culture: Culture(id: "italian", name: "Italian", imageName: "italian"))
    }
}

