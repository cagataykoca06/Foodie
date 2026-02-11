//
//  RecipeRepository.swift
//  Foodie
//
//  Repository for recipes
//

import Foundation

class RecipeRepository {
    private let sampleDataLoader: SampleDataLoader
    
    init(sampleDataLoader: SampleDataLoader) {
        self.sampleDataLoader = sampleDataLoader
    }
    
    func getAllRecipes() -> [Recipe] {
        return sampleDataLoader.recipes
    }
    
    func getRecipes(forCultureId cultureId: String) -> [Recipe] {
        return sampleDataLoader.recipes.filter { $0.cultureId == cultureId }
    }
    
    func getRecipe(byId id: String) -> Recipe? {
        return sampleDataLoader.recipes.first { $0.id == id }
    }
    
    func canCookRecipe(_ recipe: Recipe, withIngredients ingredients: [String]) -> Bool {
        let ingredientSet = Set(ingredients.map { $0.lowercased() })
        let requiredSet = Set(recipe.requiredIngredients.map { $0.lowercased() })
        return requiredSet.isSubset(of: ingredientSet)
    }
    
    func getMissingIngredients(for recipe: Recipe, withIngredients ingredients: [String]) -> [String] {
        let ingredientSet = Set(ingredients.map { $0.lowercased() })
        let requiredSet = Set(recipe.requiredIngredients.map { $0.lowercased() })
        return recipe.requiredIngredients.filter { !ingredientSet.contains($0.lowercased()) }
    }
}

