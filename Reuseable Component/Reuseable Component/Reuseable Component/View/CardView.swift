//
//  CardView.swift
//  Reuseable Component
//
//  Created by Leo Fablo Silalahi on 23/04/26.
//

import SwiftUI

struct CardView: View {
    let item: CardItem  // 👈 receives data from outside

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // Image
            Image(systemName: item.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 120)
                .foregroundColor(.gray.opacity(0.4))
                .frame(maxWidth: .infinity, maxHeight: 220)
                .background(Color.gray.opacity(0.1))
                .clipped()

            // Text
            VStack(alignment: .leading, spacing: 12) {
                Text(item.headline)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)

                Text(item.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                Text("See more")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.vertical, 16)
                    .padding(.horizontal, 32)
                    .background(Color(red: 0.44, green: 0.42, blue: 0.96))
                    .cornerRadius(14)
            }
            .padding(20)
        }
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.08), radius: 12, x: 0, y: 4)
    }
}
