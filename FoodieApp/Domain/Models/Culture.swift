//
//  Culture.swift
//  Foodie
//
//  Culture domain model
//

import Foundation

struct Culture: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let imageName: String
}

