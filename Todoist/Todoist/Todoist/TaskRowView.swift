//
//  TaskRowView.swift
//  Todoist
//
//  Created by Leo Fablo Silalahi on 18/04/26.
//

import SwiftUI
struct TaskRowView: View {
    let item: TodoItem
    let onToggle: () -> Void
    
    var body: some View {
        HStack(spacing: 14){
            
            Button(action: onToggle){
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(item.isCompleted ? .green: .gray)
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 4){
                Text(item.title)
                    .strikethrough(item.isCompleted)
                    .foregroundStyle(item.isCompleted ? .secondary: .primary)
                
                Label(item.priority.rawValue, systemImage: item.priority.icon)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    TaskRowView(
        item: TodoItem(title: "design the login screen", priority: .high) ,
        onToggle: {}
    )
    .padding()
}
