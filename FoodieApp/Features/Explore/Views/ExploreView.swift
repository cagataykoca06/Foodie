//
//  ExploreView.swift
//  Foodie
//
//  Main explore screen showing cultures
//

import SwiftUI

struct ExploreView: View {
    @StateObject private var viewModel = ExploreViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: [
                    GridItem(.flexible(), spacing: 16),
                    GridItem(.flexible(), spacing: 16)
                ], spacing: 16) {
                    ForEach(viewModel.cultures) { culture in
                        NavigationLink(destination: CultureRecipesView(culture: culture)) {
                            CultureCard(culture: culture)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Explore")
            .font(.monospacedHeadline)
            .appBackground()
            .navigationBarTitleDisplayMode(.large)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct CultureCard: View {
    let culture: Culture
    
    var body: some View {
        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.orange.opacity(0.1))
                    .frame(height: 120)
                
                Image(systemName: "globe")
                    .font(.system(size: 40))
                    .foregroundColor(.orange)
            }
            
            Text(culture.name)
                .font(.monospacedHeadline)
                .foregroundColor(.primary)
                .padding(.top, 8)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    ExploreView()
}

