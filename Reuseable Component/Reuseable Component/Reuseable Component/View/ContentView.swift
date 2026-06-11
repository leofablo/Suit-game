//
//  ContentView.swift
//  Reuseable Component
//
//  Created by Leo Fablo Silalahi on 23/04/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = CardViewModel()  // 👈 owns the ViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(viewModel.cards) { item in
                        NavigationLink {
                            CardView(item: item)
                        } label: {
                            CardView(item: item)  // 👈 passes data into card
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(20)
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Discover")
        }
    }
}
