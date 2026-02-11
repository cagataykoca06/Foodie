//
//  Recipe.swift
//  Foodie
//
//  Recipe domain model
//

import Foundation

struct Recipe: Identifiable, Codable, Hashable {
    let id: String
    let cultureId: String
    let title: String
    let imageName: String
    let description: String
    let requiredIngredients: [String]
    let steps: [RecipeStep]
    let totalTimeMinutes: Int
    
    var difficulty: String {
        if steps.count <= 3 {
            return "Easy"
        } else if steps.count <= 6 {
            return "Medium"
        } else {
            return "Hard"
        }
    }
}

