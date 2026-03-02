//
//  TaskFormView.swift
//  TaskManager
//
//  Created by Kiwi on 2/25/26.
//

import SwiftUI

struct TaskFormView : View {
    
    @State private var title: String = ""
    @State private var dueDate: Date = Date()
    @State private var priority: Priority = .low
    @State private var category : Category = .personal
    
    @EnvironmentObject var taskStore : TaskStore
    @Environment(\.dismiss) var dismiss
    
    var body: some View{
        
        NavigationStack{
            
            Form{
                Section("Task"){
                    TextField("Task", text: $title)
                }
                
                Section("Due Date"){
                    DatePicker("Due Date", selection:$dueDate, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                }
                
                Section("Priority"){
                    Picker("Priority", selection: $priority){
                        ForEach(Priority.allCases) {p in
                            Text(p.rawValue).tag(p)
                        }
                    }.pickerStyle(.segmented)
                }
                
                Section("Category") {
                    Picker("Category", selection: $category){
                        ForEach(Category.allCases){c in
                            Text(c.rawValue).tag(c)
                        }
                    }.pickerStyle(.wheel)
                }
            }
            .navigationTitle("New Task")
            .toolbar{
                
                // Cancel the new task
                ToolbarItem(placement: .navigationBarLeading){
                    
                    Button("Cancel"){
                        dismiss()
                    }
                }
                
                // Save the new task
                ToolbarItem(placement: .navigationBarTrailing){
                    Button("Add"){
                        saveTask()
                    }
                }
            }
        }
    }
    
    private func saveTask() {
        let task = Task(title: title, dueDate: dueDate, priority: priority, category: category)
        
        taskStore.addTask(task)
        NotificationManager.shared.scheduleNotification(for: task)
        dismiss()
    }
}
