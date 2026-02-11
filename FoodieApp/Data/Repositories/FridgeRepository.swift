//
//  FridgeRepository.swift
//  Foodie
//
//  Repository for fridge items using CoreData
//

import Foundation
import CoreData

class FridgeRepository {
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func getAllItems() -> [FridgeItem] {
        let request: NSFetchRequest<FridgeItem> = FridgeItem.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \FridgeItem.name, ascending: true)]
        
        do {
            return try context.fetch(request)
        } catch {
            print("Error fetching fridge items: \(error)")
            return []
        }
    }
    
    func addItem(name: String, quantity: String?) {
        let item = FridgeItem(context: context)
        item.id = UUID()
        item.name = name
        item.quantity = quantity
        
        do {
            try context.save()
        } catch {
            print("Error adding fridge item: \(error)")
        }
    }
    
    func updateItem(_ item: FridgeItem, name: String, quantity: String?) {
        item.name = name
        item.quantity = quantity
        
        do {
            try context.save()
        } catch {
            print("Error updating fridge item: \(error)")
        }
    }
    
    func deleteItem(_ item: FridgeItem) {
        context.delete(item)
        
        do {
            try context.save()
        } catch {
            print("Error deleting fridge item: \(error)")
        }
    }
    
    func getAllIngredientNames() -> [String] {
        return getAllItems().compactMap { $0.name }
    }
}

