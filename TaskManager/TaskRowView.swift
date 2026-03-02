//
//  TaskRow.swift
//  TaskManager
//
//  Created by Kiwi on 2/24/26.
//

import SwiftUI

struct TaskRowView: View {
    let task: Task
    let onToggle: () -> Void
    
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View{
        HStack(spacing: 12){
            
            // Completion circle button
            Button(action: onToggle){
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompleted ? (colorScheme == .dark ? .yellow : .accentColor) : .gray)
                    .font(.title2)
            }
            .buttonStyle(.plain)
            
            // Task info
            VStack(alignment: .leading, spacing: 4){
                Text(task.title)
                    .strikethrough(task.isCompleted)
                    .foregroundColor(task.isCompleted ? (colorScheme == .dark ? .gray : .accentColor) : .yellow)
                    .font(.body)
                
                HStack(spacing: 6){
                    Text(task.category.icon + " " + task.category.rawValue)
                    Text(".")
                    Text(task.dueDate, style: .date)
                }
                .font(.body)
                .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Priority Indicator
            Circle()
                .fill(priorityColor)
                .frame(width:10, height: 10)
        }
        .padding(.vertical, 4)
    }
    
    var priorityColor : Color {
        switch task.priority {
        case .low : return .green
        case .medium : return .orange
        case .high : return .red
        }
    }
    
    func A(first a: Int, second b: Int) -> Int{
        a + b
    }
}
