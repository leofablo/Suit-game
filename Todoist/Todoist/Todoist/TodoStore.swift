//
//  TodoStore.swift
//  Todoist
//
//  Created by Leo Fablo Silalahi on 17/04/26.
//

import Foundation
import Combine
import SwiftUI

class TodoStore: ObservableObject {

    @Published var items: [TodoItem] = []

    var completedItems: [TodoItem] {
        items.filter { $0.isCompleted }
    }

    var pendingItems: [TodoItem] {
        items.filter { !$0.isCompleted }
    }

    var completionPercentage: Double {
        guard !items.isEmpty else { return 0 }
        return Double(completedItems.count) / Double(items.count) * 100
    }

    func addItem(title: String, priority: TodoItem.Priority = .medium) {
        let newItem = TodoItem(title: title, priority: priority)
        items.append(newItem)
    }

    func toggleItem(_ item: TodoItem) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].toggleCompleted()
        }
    }

    func deleteItems(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
}
