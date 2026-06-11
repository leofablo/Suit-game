import Foundation

public struct CardItem: Identifiable, Hashable, Codable {
    public let id: UUID
    public let imageName: String
    public let headline: String
    public let description: String
    
    public init(id: UUID = UUID(), imageName: String, headline: String, description: String) {
        self.id = id
        self.imageName = imageName
        self.headline = headline
        self.description = description
    }
    
    public static let sample = CardItem(
        imageName: "sampleImage",
        headline: "Sample Headline",
        description: "This is a sample description for the CardItem model used in previews."
    )
}
