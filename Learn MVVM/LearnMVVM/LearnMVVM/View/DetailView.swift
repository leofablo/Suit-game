//
//  DetailView.swift
//  LearnMVVM
//
//  Created by Leo Fablo Silalahi on 27/04/26.
//




import SwiftUI

struct DetailView: View {
    let item: CardItem

    var body: some View {
        Text(item.headline)
    }
}
