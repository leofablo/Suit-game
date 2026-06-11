//
//  CardViewModel.swift
//  Reuseable Component
//
//  Created by Leo Fablo Silalahi on 23/04/26.
//


import Foundation
internal import Combine

class CardViewModel: ObservableObject {
    @Published var cards: [CardItem] = [
        CardItem(
            headline: "Ferris Wheel",
            description: "Write an amazing description in this dedicated card section. Each word counts.",
            imageName: "mountain.2.fill"
        ),
        (
        CardItem(
            headline: "Adventure Park",
            description: "Explore thrilling rides and attractions for the whole family. Fun for everyone.",
            imageName: "ferry.fill"
                    )
        )
    ]
}

