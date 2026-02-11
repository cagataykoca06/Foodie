//
//  FridgeItem+CoreDataProperties.swift
//  Foodie
//
//  CoreData properties for FridgeItem
//

import Foundation
import CoreData

extension FridgeItem {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<FridgeItem> {
        return NSFetchRequest<FridgeItem>(entityName: "FridgeItem")
    }
    
    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var quantity: String?
}

extension FridgeItem : Identifiable {
    
}

