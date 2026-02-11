//
//  RecipeDetailViewModel.swift
//  Foodie
//
//  ViewModel for recipe detail screen
//

import Foundation
import SwiftUI
import Combine

class RecipeDetailViewModel: ObservableObject {
    @Published var isSaved = false
    
    private let recipe: Recipe
    private let savedRecipeRepository: SavedRecipeRepository
    
    init(recipe: Recipe, savedRecipeRepository: SavedRecipeRepository = DependencyContainer.shared.savedRecipeRepository) {
        self.recipe = recipe
        self.savedRecipeRepository = savedRecipeRepository
        checkSavedStatus()
    }
    
    func checkSavedStatus() {
        isSaved = savedRecipeRepository.isRecipeSaved(recipe.id)
    }
    
    func toggleSave() {
        savedRecipeRepository.toggleSave(recipe.id)
        checkSavedStatus()
    }
}

