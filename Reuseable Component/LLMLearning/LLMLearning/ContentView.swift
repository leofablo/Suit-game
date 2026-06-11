//
//  ContentView.swift
//  LLMLearning
//
//  Created by Leo Fablo Silalahi on 24/04/26.
//

import SwiftUI
import FoundationModels

struct ContentView: View {
    
    private var largeLangguageModel = SystemLanguageModel.default
    
    var body: some View {
        VStack {
            switch largeLangguageModel.availability{
            case .available:
                Text("Available")
            case .unavailable:
                Text("Unavailable")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
