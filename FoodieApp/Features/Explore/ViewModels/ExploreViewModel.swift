//
//  ExploreViewModel.swift
//  Foodie
//
//  ViewModel for Explore screen
//

import Foundation
import SwiftUI
import Combine

class ExploreViewModel: ObservableObject {
    @Published var cultures: [Culture] = []
    @Published var isLoading = false
    
    private let cultureRepository: CultureRepository
    
    init(cultureRepository: CultureRepository = DependencyContainer.shared.cultureRepository) {
        self.cultureRepository = cultureRepository
        loadCultures()
    }
    
    func loadCultures() {
        isLoading = true
        cultures = cultureRepository.getAllCultures()
        isLoading = false
    }
}

