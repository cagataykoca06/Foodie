//
//  CultureRepository.swift
//  Foodie
//
//  Repository for cultures
//

import Foundation

class CultureRepository {
    private let sampleDataLoader: SampleDataLoader
    
    init(sampleDataLoader: SampleDataLoader) {
        self.sampleDataLoader = sampleDataLoader
    }
    
    func getAllCultures() -> [Culture] {
        return sampleDataLoader.cultures
    }
    
    func getCulture(byId id: String) -> Culture? {
        return sampleDataLoader.cultures.first { $0.id == id }
    }
}

