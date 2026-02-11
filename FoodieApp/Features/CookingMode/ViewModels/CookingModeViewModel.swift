//
//  CookingModeViewModel.swift
//  Foodie
//
//  ViewModel for cooking mode
//

import Foundation
import SwiftUI
import Combine
import UserNotifications

class CookingModeViewModel: ObservableObject {
    @Published var completedSteps: Set<String> = []
    @Published var elapsedTime: TimeInterval = 0
    @Published var isPaused = false
    @Published var stepRemainingTimes: [String: TimeInterval] = [:]
    
    let recipe: Recipe
    private var overallTimer: Timer?
    private var stepTimerEndDates: [String: Date] = [:]
    private var uiUpdateTimer: Timer?
    private let notificationService = LocalNotificationService.shared
    
    init(recipe: Recipe) {
        self.recipe = recipe
        initializeStepTimers()
        startUIUpdateTimer()
    }
    
    private func initializeStepTimers() {
        for step in recipe.steps {
            if let duration = step.durationSeconds {
                stepRemainingTimes[step.id] = TimeInterval(duration)
            }
        }
    }
    
    private func startUIUpdateTimer() {
        uiUpdateTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            self.updateStepRemainingTimes()
        }
        RunLoop.main.add(uiUpdateTimer!, forMode: .common)
    }
    
    private func updateStepRemainingTimes() {
        for (stepId, endDate) in stepTimerEndDates {
            let remaining = max(0, endDate.timeIntervalSinceNow)
            stepRemainingTimes[stepId] = remaining
            
            if remaining == 0 && !completedSteps.contains(stepId) {
                // Timer finished - trigger in-app alert
                if let step = recipe.steps.first(where: { $0.id == stepId }) {
                    triggerAlarm(for: step)
                }
                // Clean up finished timer
                stepTimerEndDates.removeValue(forKey: stepId)
                cancelStepNotification(stepId)
            }
        }
    }
    
    func startCooking() {
        startOverallTimer()
    }
    
    func pauseCooking() {
        isPaused = true
        overallTimer?.invalidate()
        pauseAllStepTimers()
    }
    
    func resumeCooking() {
        isPaused = false
        startOverallTimer()
        resumeAllStepTimers()
    }
    
    func stopCooking() {
        overallTimer?.invalidate()
        uiUpdateTimer?.invalidate()
        cancelAllStepTimers()
        cancelAllNotifications()
    }
    
    private func startOverallTimer() {
        overallTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self, !self.isPaused else { return }
            self.elapsedTime += 1.0
        }
    }
    
    func toggleStepCompletion(_ stepId: String) {
        if completedSteps.contains(stepId) {
            completedSteps.remove(stepId)
        } else {
            completedSteps.insert(stepId)
            
            // Cancel timer and notification if step is completed early
            cancelStepTimer(stepId)
            cancelStepNotification(stepId)
        }
    }
    
    func startStepTimer(_ stepId: String) {
        guard let step = recipe.steps.first(where: { $0.id == stepId }),
              let duration = step.durationSeconds,
              duration > 0,
              !completedSteps.contains(stepId),
              stepTimerEndDates[stepId] == nil else {
            return
        }
        
        // Use remaining time if available, otherwise use full duration
        let remainingTime = stepRemainingTimes[stepId] ?? TimeInterval(duration)
        let endDate = Date().addingTimeInterval(remainingTime)
        stepTimerEndDates[stepId] = endDate
        stepRemainingTimes[stepId] = remainingTime
        
        // Schedule notification
        let notificationId = "stepTimer.\(recipe.id).\(step.id)"
        notificationService.scheduleStepTimerNotification(
            id: notificationId,
            title: "Step timer finished",
            body: "Time to check the stove step.",
            fireDate: endDate
        )
    }
    
    private func triggerAlarm(for step: RecipeStep) {
        // Play haptic feedback
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.warning)
        
        // Show in-app alert (handled by view)
        DispatchQueue.main.async {
            // The view will observe stepRemainingTimes changes to show alerts
        }
    }
    
    private func cancelStepTimer(_ stepId: String) {
        stepTimerEndDates.removeValue(forKey: stepId)
        // Keep the remaining time in stepRemainingTimes for display
    }
    
    private func cancelStepNotification(_ stepId: String) {
        let notificationId = "stepTimer.\(recipe.id).\(stepId)"
        notificationService.cancelNotification(id: notificationId)
    }
    
    private func pauseAllStepTimers() {
        // Step timers continue via endDate, so no action needed
        // The UI update timer will continue to compute remaining time from endDate
    }
    
    private func resumeAllStepTimers() {
        // Step timers continue via endDate, so no action needed
    }
    
    private func cancelAllStepTimers() {
        for stepId in stepTimerEndDates.keys {
            cancelStepNotification(stepId)
        }
        stepTimerEndDates.removeAll()
    }
    
    private func cancelAllNotifications() {
        for step in recipe.steps {
            if step.hasTimer {
                cancelStepNotification(step.id)
            }
        }
    }
    
    func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    deinit {
        uiUpdateTimer?.invalidate()
        stopCooking()
    }
}
