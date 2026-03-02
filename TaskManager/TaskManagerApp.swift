//
//  TaskManagerApp.swift
//  TaskManager
//
//  Created by Kiwi on 2/24/26.
//

import SwiftUI

@main
struct TaskManagerApp: App {
    @StateObject private var taskStore = TaskStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(taskStore)
                .onAppear(perform: NotificationManager.shared.requestPermission)
        }
    }
}
