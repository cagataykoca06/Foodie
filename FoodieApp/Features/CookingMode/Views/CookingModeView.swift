//
//  CookingModeView.swift
//  Foodie
//
//  Cooking mode screen with steps and timers
//

import SwiftUI

struct CookingModeView: View {
    let recipe: Recipe
    @StateObject private var viewModel: CookingModeViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showingTimerAlert: RecipeStep?
    
    init(recipe: Recipe) {
        self.recipe = recipe
        _viewModel = StateObject(wrappedValue: CookingModeViewModel(recipe: recipe))
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Timer header
                VStack(spacing: 8) {
                    Text("Cooking Time")
                        .font(.monospacedHeadline)
                        .foregroundColor(.secondary)
                    
                    Text(viewModel.formatTime(viewModel.elapsedTime))
                        .font(.system(size: 48, weight: .bold, design: .monospaced))
                        .foregroundColor(.orange)
                    
                    HStack(spacing: 20) {
                        if viewModel.isPaused {
                            Button(action: {
                                viewModel.resumeCooking()
                            }) {
                                Label("Resume", systemImage: "play.fill")
                                    .font(.monospacedBody)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .background(Color.green)
                                    .cornerRadius(12)
                            }
                        } else {
                            Button(action: {
                                viewModel.pauseCooking()
                            }) {
                                Label("Pause", systemImage: "pause.fill")
                                    .font(.monospacedBody)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .background(Color.orange)
                                    .cornerRadius(12)
                            }
                        }
                        
                        Button(action: {
                            viewModel.stopCooking()
                            dismiss()
                        }) {
                            Label("Stop", systemImage: "stop.fill")
                                .font(.monospacedBody)
                                .foregroundColor(.white)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color.red)
                                .cornerRadius(12)
                        }
                    }
                    .padding(.top, 8)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.white)
                
                // Steps list
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(recipe.steps.sorted(by: { $0.order < $1.order })) { step in
                            CookingStepRow(
                                step: step,
                                isCompleted: viewModel.completedSteps.contains(step.id),
                                remainingTime: viewModel.stepRemainingTimes[step.id],
                                onToggle: {
                                    viewModel.toggleStepCompletion(step.id)
                                },
                                onStartTimer: {
                                    viewModel.startStepTimer(step.id)
                                }
                            )
                        }
                    }
                    .padding()
                }
            }
            .appBackground()
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        viewModel.stopCooking()
                        dismiss()
                    }
                    .font(.monospacedBody)
                }
            }
            .onAppear {
                viewModel.startCooking()
            }
            .onChange(of: viewModel.stepRemainingTimes) { _ in
                // Check if any timer finished
                for step in recipe.steps {
                    if let remaining = viewModel.stepRemainingTimes[step.id], remaining == 0, step.hasTimer {
                        showingTimerAlert = step
                    }
                }
            }
            .alert(item: $showingTimerAlert) { step in
                Alert(
                    title: Text("Timer Complete!"),
                    message: Text("Step \(step.order): \(step.text)"),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
}

struct CookingStepRow: View {
    let step: RecipeStep
    let isCompleted: Bool
    let remainingTime: TimeInterval?
    let onToggle: () -> Void
    let onStartTimer: () -> Void
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            // Step number and checkbox
            VStack {
                ZStack {
                    Circle()
                        .fill(isCompleted ? Color.orange : Color.gray.opacity(0.2))
                        .frame(width: 40, height: 40)
                    
                    if isCompleted {
                        Image(systemName: "checkmark")
                            .foregroundColor(.white)
                            .font(.monospacedHeadline)
                    } else {
                        Text("\(step.order)")
                            .font(.monospacedHeadline)
                            .foregroundColor(.primary)
                    }
                }
                .onTapGesture {
                    onToggle()
                }
            }
            
            // Step content
            VStack(alignment: .leading, spacing: 8) {
                Text(step.text)
                    .font(.monospacedBody)
                    .strikethrough(isCompleted)
                    .foregroundColor(isCompleted ? .secondary : .primary)
                
                if step.hasTimer, let remaining = remainingTime {
                    HStack {
                        Image(systemName: "timer")
                            .foregroundColor(.orange)
                            .font(.monospacedCaption)
                        
                        if remaining > 0 {
                            Text(formatTime(remaining))
                                .font(.monospacedCaption)
                                .foregroundColor(.orange)
                            
                            Button(action: {
                                onStartTimer()
                            }) {
                                Text("Start Timer")
                                    .font(.monospacedCaption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.orange.opacity(0.2))
                                    .foregroundColor(.orange)
                                    .cornerRadius(6)
                            }
                        } else {
                            Text("Timer finished!")
                                .font(.monospacedCaption)
                                .foregroundColor(.red)
                                .fontWeight(.semibold)
                        }
                    }
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
    
    private func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

#Preview {
    CookingModeView(recipe: SampleDataLoader.shared.recipes[0])
}

