


//
//  TodoItem.swift
//  Todoist
//
//  Created by Leo Fablo Silalahi on 17/04/26.
//

import Foundation

struct TodoItem: Identifiable {
    let id: UUID
    var title: String
    var isCompleted: Bool
    var priority: Priority
    let createdAt: Date
    
    init(title: String, priority: Priority = .medium) {
        self.id = UUID()
        self.title = title
        self.isCompleted = false
        self.priority = priority
        self.createdAt = Date()
    }
    
    mutating func toggleCompleted(){
        isCompleted.toggle()
    }
    
    
    enum Priority: String, CaseIterable{
        case low = "Low"
        case medium = "Medium"
        case high = "High"
        
        var color: String{
            switch self {
            case.low: return "gray"
            case.medium: return "blue"
            case.high: return "red"
            }
        }
        
        var icon: String{
            switch self {
            case.low: return "arrow.down"
            case.medium: return "minus"
            case.high: return "arrow.up"
            }
        }
    }
}

