//
//  AddTaskView.swift
//  Todoist
//
//  Created by Leo Fablo Silalahi on 18/04/26.
//

import SwiftUI

import SwiftUI

struct AddTaskView: View {
    @ObservedObject var store: TodoStore
    @Environment(\.dismiss) var dismiss

    @State private var title: String = ""
    @State private var selectedPriority: TodoItem.Priority = .medium

    var body: some View {
        NavigationStack {
            Form {
                Section("Task") {
                    TextField("What needs to be done?", text: $title)
                }

                Section("Priority") {
                    Picker("Priority", selection: $selectedPriority) {
                        ForEach(TodoItem.Priority.allCases, id: \.self) { priority in
                            Label(priority.rawValue,
                                  systemImage: priority.icon)
                                .tag(priority)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let trimmed = title.trimmingCharacters(
                            in: .whitespaces)
                        guard !trimmed.isEmpty else { return }
                        store.addItem(title: trimmed,
                                      priority: selectedPriority)
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    AddTaskView(store: TodoStore())
}
