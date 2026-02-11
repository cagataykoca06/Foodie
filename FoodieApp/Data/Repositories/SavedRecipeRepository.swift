//
//  SavedRecipeRepository.swift
//  Foodie
//
//  Repository for saved recipes using CoreData
//

import Foundation
import CoreData

class SavedRecipeRepository {
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func getAllSavedRecipeIds() -> [String] {
        let request: NSFetchRequest<SavedRecipe> = SavedRecipe.fetchRequest()
        do {
            let saved = try context.fetch(request)
            return saved.compactMap { $0.recipeId }
        } catch {
            print("Error fetching saved recipes: \(error)")
            return []
        }
    }
    
    func isRecipeSaved(_ recipeId: String) -> Bool {
        let request: NSFetchRequest<SavedRecipe> = SavedRecipe.fetchRequest()
        request.predicate = NSPredicate(format: "recipeId == %@", recipeId)
        do {
            let count = try context.count(for: request)
            return count > 0
        } catch {
            print("Error checking saved recipe: \(error)")
            return false
        }
    }
    
    func saveRecipe(_ recipeId: String) {
        guard !isRecipeSaved(recipeId) else { return }
        
        let saved = SavedRecipe(context: context)
        saved.id = UUID()
        saved.recipeId = recipeId
        
        do {
            try context.save()
        } catch {
            print("Error saving recipe: \(error)")
        }
    }
    
    func unsaveRecipe(_ recipeId: String) {
        let request: NSFetchRequest<SavedRecipe> = SavedRecipe.fetchRequest()
        request.predicate = NSPredicate(format: "recipeId == %@", recipeId)
        
        do {
            let saved = try context.fetch(request)
            saved.forEach { context.delete($0) }
            try context.save()
        } catch {
            print("Error unsaving recipe: \(error)")
        }
    }
    
    func toggleSave(_ recipeId: String) {
        if isRecipeSaved(recipeId) {
            unsaveRecipe(recipeId)
        } else {
            saveRecipe(recipeId)
        }
    }
}

