//
//  NotificationManager.swift
//  TaskManager
//
//  Created by Kiwi on 2/27/26.
//

import SwiftUI
import UserNotifications

class NotificationManager {
    static let shared = NotificationManager()
    
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) {granted, error in
            print("Permission granted: \(granted)")
        }
    }
    
    func scheduleNotification(for task: Task) {
        
        // Content
        let content = UNMutableNotificationContent()
        content.title = task.title
        content.body = "Your task is due today!"
        content.sound = .default
        
        // Trigger
        let component = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: task.dueDate)
        let trigger = UNCalendarNotificationTrigger(dateMatching: component, repeats: false)
        
        // Request
        let request = UNNotificationRequest(identifier: task.id.uuidString, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    func cancelNotification(_ task: Task){
        
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [task.id.uuidString])
        
    }
    
    func updateBadge(_ tasks: [Task]) {
        let count = tasks.filter { !$0.isCompleted }.count
        
        UNUserNotificationCenter.current().setBadgeCount(count) { error in
            if let error = error {
                print("Error setting badge: \(error)")
            }
        }
    }
}
