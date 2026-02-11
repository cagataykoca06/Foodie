//
//  Ingredient.swift
//  Foodie
//
//  Ingredient domain model
//

import Foundation

struct Ingredient: Identifiable, Codable, Hashable {
    let id: String
    let name: String
}

