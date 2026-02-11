//
//  FridgeView.swift
//  Foodie
//
//  Fridge screen with ingredients and can cook recipes
//

import SwiftUI
import CoreData

struct FridgeView: View {
    @StateObject private var viewModel = FridgeViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Segmented control
                Picker("", selection: $viewModel.selectedTab) {
                    Text("Ingredients").tag(0)
                        .font(.monospacedBody)
                    Text("Can Cook").tag(1)
                        .font(.monospacedBody)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                .monospacedFont()
                
                // Content
                if viewModel.selectedTab == 0 {
                    IngredientsListView(viewModel: viewModel)
                } else {
                    CanCookListView(viewModel: viewModel)
                }
            }
            .navigationTitle("Fridge")
            .font(.monospacedHeadline)
            .appBackground()
            .sheet(isPresented: $viewModel.showingAddItem) {
                AddFridgeItemView(viewModel: viewModel)
            }
            .sheet(item: $viewModel.editingItem) { item in
                EditFridgeItemView(viewModel: viewModel, item: item)
            }
        }
    }
}

struct IngredientsListView: View {
    @ObservedObject var viewModel: FridgeViewModel
    
    var body: some View {
        List {
            ForEach(viewModel.fridgeItems) { item in
                HStack {
                    VStack(alignment: .leading) {
                        Text(item.name ?? "Unknown")
                            .font(.monospacedHeadline)
                        
                        if let quantity = item.quantity, !quantity.isEmpty {
                            Text(quantity)
                                .font(.monospacedSubheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Spacer()
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    viewModel.editingItem = item
                }
            }
            .onDelete { indexSet in
                for index in indexSet {
                    viewModel.deleteItem(viewModel.fridgeItems[index])
                }
            }
        }
        .overlay(
            Group {
                if viewModel.fridgeItems.isEmpty {
                    VStack {
                        Image(systemName: "refrigerator")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("No ingredients yet")
                            .font(.monospacedHeadline)
                            .foregroundColor(.secondary)
                            .padding(.top)
                    }
                }
            }
        )
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    viewModel.showingAddItem = true
                }) {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

struct CanCookListView: View {
    @ObservedObject var viewModel: FridgeViewModel
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.canCookRecipes) { recipe in
                    NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
                        RecipeRow(recipe: recipe)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding()
        }
        .overlay(
            Group {
                if viewModel.canCookRecipes.isEmpty {
                    VStack {
                        Image(systemName: "fork.knife")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("No recipes available")
                            .font(.monospacedHeadline)
                            .foregroundColor(.secondary)
                            .padding(.top)
                        Text("Add ingredients to your fridge to see recipes you can cook")
                            .font(.monospacedSubheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                            .padding(.top, 4)
                    }
                }
            }
        )
    }
}

struct AddFridgeItemView: View {
    @ObservedObject var viewModel: FridgeViewModel
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    @State private var quantity = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Ingredient Details")
                    .font(.monospacedHeadline)) {
                    TextField("Ingredient name", text: $name)
                        .font(.monospacedBody)
                    TextField("Quantity (optional)", text: $quantity)
                        .font(.monospacedBody)
                }
            }
            .navigationTitle("Add Ingredient")
            .font(.monospacedHeadline)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .font(.monospacedBody)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        viewModel.addItem(name: name, quantity: quantity.isEmpty ? nil : quantity)
                        dismiss()
                    }
                    .font(.monospacedBody)
                    .disabled(name.isEmpty)
                }
            }
        }
    }
}

struct EditFridgeItemView: View {
    @ObservedObject var viewModel: FridgeViewModel
    @Environment(\.dismiss) var dismiss
    let item: FridgeItem
    @State private var name: String
    @State private var quantity: String
    
    init(viewModel: FridgeViewModel, item: FridgeItem) {
        self.viewModel = viewModel
        self.item = item
        _name = State(initialValue: item.name ?? "")
        _quantity = State(initialValue: item.quantity ?? "")
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Ingredient Details")
                    .font(.monospacedHeadline)) {
                    TextField("Ingredient name", text: $name)
                        .font(.monospacedBody)
                    TextField("Quantity (optional)", text: $quantity)
                        .font(.monospacedBody)
                }
            }
            .navigationTitle("Edit Ingredient")
            .font(.monospacedHeadline)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .font(.monospacedBody)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        viewModel.updateItem(item, name: name, quantity: quantity.isEmpty ? nil : quantity)
                        dismiss()
                    }
                    .font(.monospacedBody)
                    .disabled(name.isEmpty)
                }
            }
        }
    }
}

#Preview {
    FridgeView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}

