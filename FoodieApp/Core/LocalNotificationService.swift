//
//  LocalNotificationService.swift
//  Foodie
//
//  Service for managing local notifications for step timers
//

import Foundation
import UserNotifications

class LocalNotificationService {
    static let shared = LocalNotificationService()
    
    private init() {}
    
    /// Request notification authorization if needed (only if status is notDetermined)
    func requestAuthorizationIfNeeded() async -> Bool {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()
        
        switch settings.authorizationStatus {
        case .notDetermined:
            do {
                return try await center.requestAuthorization(options: [.alert, .sound, .badge])
            } catch {
                print("Error requesting notification authorization: \(error)")
                return false
            }
        case .authorized, .provisional, .ephemeral:
            return true
        case .denied:
            return false
        @unknown default:
            return false
        }
    }
    
    /// Schedule a step timer notification
    func scheduleStepTimerNotification(id: String, title: String, body: String, fireDate: Date) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
        let timeInterval = max(0, fireDate.timeIntervalSinceNow)
        guard timeInterval > 0 else {
            // Fire date is in the past, don't schedule
            return
        }
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: timeInterval, repeats: false)
        let request = UNNotificationRequest(identifier: id, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling notification: \(error)")
            }
        }
    }
    
    /// Cancel a pending notification
    func cancelNotification(id: String) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [id])
    }
    
    /// Get current notification settings status
    func notificationSettingsStatus() async -> UNAuthorizationStatus {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        return settings.authorizationStatus
    }
}

