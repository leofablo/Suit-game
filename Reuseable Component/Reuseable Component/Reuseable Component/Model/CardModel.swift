//
//  CardModel.swift
//  Reuseable Component
//
//  Created by Leo Fablo Silalahi on 23/04/26.
//


import Foundation

struct CardItem: Identifiable {
    
    let id:UUID = UUID()
    let headline:String
    let description:String
    let imageName:String
}
