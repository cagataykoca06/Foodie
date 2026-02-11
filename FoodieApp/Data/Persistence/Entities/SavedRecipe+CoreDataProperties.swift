//
//  SavedRecipe+CoreDataProperties.swift
//  Foodie
//
//  CoreData properties for SavedRecipe
//

import Foundation
import CoreData

extension SavedRecipe {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<SavedRecipe> {
        return NSFetchRequest<SavedRecipe>(entityName: "SavedRecipe")
    }
    
    @NSManaged public var id: UUID?
    @NSManaged public var recipeId: String?
}

extension SavedRecipe : Identifiable {
    
}

