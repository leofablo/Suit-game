//
//  DetailView.swift
//  Reuseable Component
//
//  Created by Leo Fablo Silalahi on 23/04/26.
//


struct DetailView: View {
    let item: CardItem  // 👈 receives data from card

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Image(systemName: item.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 120)
                    .foregroundColor(.gray.opacity(0.4))
                    .frame(maxWidth: .infinity, maxHeight: 280)
                    .background(Color.gray.opacity(0.1))
                    .clipped()

                VStack(alignment: .leading, spacing: 16) {
                    Text(item.headline)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(item.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationTitle(item.headline)
        .navigationBarTitleDisplayMode(.inline)
    }
}
