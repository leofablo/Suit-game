//
//  ContentView.swift
//  LearnMVVM
//
//  Created by Leo Fablo Silalahi on 27/04/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = CardViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(viewModel.cards) { item in
                        NavigationLink(destination: DetailView(item: item)) {
                            CardView(item: item)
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
