//
//  RecipeStep.swift
//  Foodie
//
//  Recipe step domain model
//

import Foundation

struct RecipeStep: Identifiable, Codable, Hashable {
    let id: String
    let order: Int
    let text: String
    let durationSeconds: Int?
    let isStoveStep: Bool
    
    var hasTimer: Bool {
        durationSeconds != nil && durationSeconds! > 0
    }
}

