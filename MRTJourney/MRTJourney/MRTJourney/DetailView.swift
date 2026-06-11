import SwiftUI

struct DetailView: View {
    let item: CardItem
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Image(item.image)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(10)
                
                Text(item.headline)
                    .font(.title)
                    .fontWeight(.bold)
                
                Text(item.subheadline)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
        }
        .navigationTitle(item.headline)
    }
}

#Preview {
    NavigationStack {
        DetailView(item: CardItem.sample)
    }
}
