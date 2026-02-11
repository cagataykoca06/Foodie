//
//  SavedRecipesViewModel.swift
//  Foodie
//
//  ViewModel for saved recipes
//

import Foundation
import SwiftUI
import Combine

class SavedRecipesViewModel: ObservableObject {
    @Published var savedRecipes: [Recipe] = []
    
    private let savedRecipeRepository: SavedRecipeRepository
    private let recipeRepository: RecipeRepository
    
    init(
        savedRecipeRepository: SavedRecipeRepository = DependencyContainer.shared.savedRecipeRepository,
        recipeRepository: RecipeRepository = DependencyContainer.shared.recipeRepository
    ) {
        self.savedRecipeRepository = savedRecipeRepository
        self.recipeRepository = recipeRepository
    }
    
    func loadSavedRecipes() {
        let savedIds = savedRecipeRepository.getAllSavedRecipeIds()
        savedRecipes = savedIds.compactMap { recipeRepository.getRecipe(byId: $0) }
    }
}

