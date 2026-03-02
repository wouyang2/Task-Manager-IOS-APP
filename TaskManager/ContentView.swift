//
//  ContentView.swift
//  TaskManager
//
//  Created by Kiwi on 2/24/26.
//

import SwiftUI

enum Sorting: String, CaseIterable, Identifiable{
    case dueDate = "Due Date"
    case priority = "Priority"
    
    var id : String {rawValue}
}

struct ContentView: View {
    
    @EnvironmentObject var taskStore:TaskStore
    @State private var showingAddTask : Bool = false
    @State private var categoryFilter : Category? = nil
    @State private var sorting : Sorting = .dueDate
    @State private var showFilterDialog : Bool = false
    @State private var showSortingDialog : Bool = false
    
    var filteredTasks : [Task] {
        var filter : [Task] = []
        
        if (categoryFilter == nil){
            filter = taskStore.tasks
        }
        else{
            filter = taskStore.tasks.filter{$0.category == categoryFilter}
        }
        
        var filterCompleted : [Task] = []
        
        if (sorting == .dueDate){
            filterCompleted = filter.sorted(by: {$0.dueDate < $1.dueDate})
        }
        else if sorting == .priority{
            filterCompleted = filter.sorted(by: {
                converter($0.priority) > converter($1.priority)
            })
        }
        
        return filterCompleted
    }
    
    private func converter(_ p: Priority) -> Int {
        switch p {
        case .low : return 0
        case .medium : return 1
        case .high : return 2
        }
    }
    
    var groupedTasks : (dueToday: [Task], upcoming: [Task]){
        
        var dueToday : [Task] = []
        var upcoming : [Task] = []
        
        filteredTasks.forEach{task in
            
            if (Calendar.current.isDateInToday(task.dueDate)){
                dueToday.append(task)
            }
            else{
                upcoming.append(task)
            }
        }
        return (dueToday, upcoming)
    }
    
    var body: some View {
        NavigationStack{
            
            Group{
                if (filteredTasks.isEmpty){
                    VStack{
                        Image(systemName: "checklist").font(.largeTitle)
                        Text("No tasks yet.").font(.system(size: 30)).fontWeight(.bold)
                        Text("Add a task to get started.").foregroundColor(.secondary).font(.system(size:20))
                    }
                }
                // No Task list is empty
                else{
                    List{
                        Section ("Due Today"){
                            ForEach(groupedTasks.dueToday) {task in
                                TaskRowView(task : task){
                                    taskStore.toggleComplete(task)
                                }
                            }.onDelete {offsets in
                                taskStore.deleteTask(offsets)
                            }
                        }
                        
                        Section ("Upcoming"){
                            ForEach(groupedTasks.upcoming) {task in
                                TaskRowView(task : task){
                                    taskStore.toggleComplete(task)
                                }
                                
                            }
                            .onDelete {offsets in
                                taskStore.deleteTask(offsets)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Taskly")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing){
                    
                    HStack {
                        Menu {
                            Button{
                                sorting = .dueDate
                            }label:{
                                if sorting == .dueDate{
                                    Label("Sort by Due Date", systemImage: "checkmark")
                                }
                                else {
                                    Text("Sort by Due Date")
                                }
                            }
                            
                            Button{
                                sorting = .priority
                            }label:{
                                if sorting == .priority{
                                    Label("Sort by Priority", systemImage: "checkmark")
                                }
                                else{
                                    Text("Sort by Priority")
                                }
                            }
                            
                            Button("Filter by Category"){
                                showFilterDialog = true
                            }
                        }label: {
                            Image(systemName: "line.3.horizontal.decrease")
                        }
                            
                        Button{
                            showingAddTask = true
                        } label: {
                            Image(systemName: "plus")
                        }
                        
                    }
                }
                
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton().font(.system(size: 20))
                }
            }
        }
        .sheet(isPresented: $showingAddTask){
            TaskFormView()
        }
        .sheet(isPresented: $showFilterDialog){
            FilterSheetView(categoryFilter: $categoryFilter)
        }
    }
}

#Preview {
    ContentView().environmentObject(TaskStore())
}
