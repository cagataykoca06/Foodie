//
//  DependencyContainer.swift
//  Foodie
//
//  Dependency injection container
//

import Foundation
import CoreData

class DependencyContainer {
    static let shared = DependencyContainer()
    
    lazy var recipeRepository: RecipeRepository = {
        RecipeRepository(sampleDataLoader: SampleDataLoader.shared)
    }()
    
    lazy var cultureRepository: CultureRepository = {
        CultureRepository(sampleDataLoader: SampleDataLoader.shared)
    }()
    
    lazy var savedRecipeRepository: SavedRecipeRepository = {
        SavedRecipeRepository(context: PersistenceController.shared.container.viewContext)
    }()
    
    lazy var fridgeRepository: FridgeRepository = {
        FridgeRepository(context: PersistenceController.shared.container.viewContext)
    }()
    
    private init() {}
}

