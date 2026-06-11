//
//  ContentView.swift
//  Todoist
//
//  Created by Leo Fablo Silalahi on 17/04/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var store = TodoStore()
    @State private var showingAddTask = false
    
    var body: some View {
        
        NavigationStack{
            List{
                ForEach(store.items) { item in
                    TaskRowView(item: item) {
                        store.toggleItem(item)
                    }
                }
                
                .onDelete { offsets in
                    store.deleteItems(at: offsets)
                }
            }
            
            .navigationTitle("My Tasks")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing){
                    Button {
                        showingAddTask = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            
            .sheet(isPresented: $showingAddTask){
                AddTaskView(store:store)
            }
            
            .overlay {
                if store.items.isEmpty{
                    VStack(spacing: 12){
                        Image(systemName: "checkmark.circle")
                            .font(.system(size: 48))
                            .foregroundStyle(.secondary)
                        Text("No Tasks Yet")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                        Text("Tap + to add your first task")
                            .font(.caption)
                            .foregroundStyle(.tertiary)
                        
                    }
                }
            }
        }
    
    }
}

#Preview {
    ContentView()
}
