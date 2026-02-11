//
//  CultureRecipesViewModel.swift
//  Foodie
//
//  ViewModel for culture recipes list
//

import Foundation
import SwiftUI
import Combine

class CultureRecipesViewModel: ObservableObject {
    @Published var recipes: [Recipe] = []
    @Published var isLoading = false
    
    private let recipeRepository: RecipeRepository
    private let cultureId: String
    
    init(cultureId: String, recipeRepository: RecipeRepository = DependencyContainer.shared.recipeRepository) {
        self.cultureId = cultureId
        self.recipeRepository = recipeRepository
        loadRecipes()
    }
    
    func loadRecipes() {
        isLoading = true
        recipes = recipeRepository.getRecipes(forCultureId: cultureId)
        isLoading = false
    }
}

