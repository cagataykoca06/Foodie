//
//  FridgeViewModel.swift
//  Foodie
//
//  ViewModel for fridge screen
//

import Foundation
import SwiftUI
import CoreData
import Combine

class FridgeViewModel: ObservableObject {
    @Published var selectedTab = 0
    @Published var fridgeItems: [FridgeItem] = []
    @Published var canCookRecipes: [Recipe] = []
    @Published var showingAddItem = false
    @Published var editingItem: FridgeItem?
    
    private let fridgeRepository: FridgeRepository
    private let recipeRepository: RecipeRepository
    
    init(
        fridgeRepository: FridgeRepository = DependencyContainer.shared.fridgeRepository,
        recipeRepository: RecipeRepository = DependencyContainer.shared.recipeRepository
    ) {
        self.fridgeRepository = fridgeRepository
        self.recipeRepository = recipeRepository
        loadItems()
    }
    
    func loadItems() {
        fridgeItems = fridgeRepository.getAllItems()
        updateCanCookRecipes()
    }
    
    func addItem(name: String, quantity: String?) {
        fridgeRepository.addItem(name: name, quantity: quantity)
        loadItems()
    }
    
    func updateItem(_ item: FridgeItem, name: String, quantity: String?) {
        fridgeRepository.updateItem(item, name: name, quantity: quantity)
        loadItems()
    }
    
    func deleteItem(_ item: FridgeItem) {
        fridgeRepository.deleteItem(item)
        loadItems()
    }
    
    private func updateCanCookRecipes() {
        let ingredientNames = fridgeRepository.getAllIngredientNames()
        let allRecipes = recipeRepository.getAllRecipes()
        
        canCookRecipes = allRecipes.filter { recipe in
            recipeRepository.canCookRecipe(recipe, withIngredients: ingredientNames)
        }
    }
    
    func getMissingIngredients(for recipe: Recipe) -> [String] {
        let ingredientNames = fridgeRepository.getAllIngredientNames()
        return recipeRepository.getMissingIngredients(for: recipe, withIngredients: ingredientNames)
    }
}

