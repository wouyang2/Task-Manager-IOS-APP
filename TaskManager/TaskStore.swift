//
//  TaskStore.swift
//  TaskManager
//
//  Created by Kiwi on 2/24/26.
//

import Foundation
import Combine
import SwiftUI

class TaskStore: ObservableObject {
    
    @Published var tasks:[Task] = [] {
        
        didSet {
            save()
            NotificationManager.shared.updateBadge(tasks)
        }
    }
    
    private let storagekey = "saved_tasks"
    
    init () {
        load()
    }
    
    func addTask(_ task: Task){
        withAnimation{
            tasks.append(task)
        }
    }
    
    func deleteTask(_ offsets: IndexSet){
        
        let removedTasks = offsets.map{tasks[$0]}
        
        withAnimation{
            tasks.remove(atOffsets: offsets)
        }
        
        removedTasks.forEach{ task in
            NotificationManager.shared.cancelNotification(task)
        }
        
    }
    
    func toggleComplete(_ task: Task){
        if let index = tasks.firstIndex(where: { $0.id == task.id}){
            tasks[index].isCompleted.toggle()
            
            if tasks[index].isCompleted {
                NotificationManager.shared.cancelNotification(task)
            }
        }
    }
    
    func updateTask(_ updated: Task){
        if let index = tasks.firstIndex(where: {$0.id == updated.id}){
            tasks[index] = updated
        }
    }
    
    private func save (){
        if let encoded = try? JSONEncoder().encode(tasks){
            UserDefaults.standard.set(encoded, forKey: storagekey)
        }
    }
    
    private func load() {
        if let data = UserDefaults.standard.data(forKey: storagekey),
           let decoded = try? JSONDecoder().decode([Task].self, from: data){
            
            tasks = decoded
        }
    }
}
