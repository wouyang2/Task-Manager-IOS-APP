//
//  model.swift
//  TaskManager
//
//  Created by Kiwi on 2/24/26.
//

import Foundation

enum Priority: String, CaseIterable, Codable, Identifiable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"
    
    var id: String{rawValue}
    
    var color : String {
        switch self {
        case .low : return "green"
        case .medium : return "orange"
        case .high : return "red"
        }
    }
}

enum Category: String, CaseIterable, Codable, Identifiable {
    
    case work = "Work"
    case personal = "Personal"
    case shopping = "Shopping"
    case health = "Health"
    
    var id: String {rawValue}
    
    var icon: String {
        switch self {
        case .work: return "💼"
        case .personal: return "🙂"
        case .shopping: return "🛒"
        case .health: return "❤️"
        }
    }
}

struct Task: Identifiable, Codable{
    var id: UUID = UUID()
    var title: String
    var isCompleted: Bool = false
    var dueDate: Date
    var priority: Priority
    var category: Category
}
