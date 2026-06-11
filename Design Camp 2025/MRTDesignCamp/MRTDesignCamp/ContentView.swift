import SwiftUI

// MARK: - Data Models

struct Station {
    let name: String
}

struct ServiceItem {
    let iconName: String // e.g., "leaf.fill"
    let title: String
    let services: [String]
}

// MARK: - Reusable View Component (ServiceCardView)

struct ServiceCardView: View {
    let serviceItem: ServiceItem
    
    var body: some View {
        HStack(spacing: 15) {
            // Icon Area (Circular image placeholder)
            Image(systemName: serviceItem.iconName)
                .resizable()
                .frame(width: 60, height: 60)
                .padding(8)
                .background(Color.yellow.opacity(0.2)) // Placeholder background color matching the screenshot's feel
                .clipShape(Circle())

            // Text Content Area
            VStack(alignment: .leading, spacing: 4) {
                Text(serviceItem.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                ForEach(serviceItem.services, id: \.self) { service in
                    Text(service)
                        .font(.callout)
                        .foregroundColor(.gray)
                }
            }
        }
    }
}

// MARK: - Main Content View

struct ContentView: View {
    // Placeholder Data simulating the screenshot content
    let currentStation = Station(name: "MRT Mandiri")
    let destinationStation = Station(name: "MRT BNI City")

    let serviceData: [ServiceItem] = [
        // Left Column Services (Grouping similar services)
        ServiceItem(iconName: "leaf.fill", title: "Coffee Cangciment", services: ["Coffee Tuku", "Coffee Roasty", "Coffee Anomali"]),
        ServiceItem(iconName: "person.crop.circle.fill", title: "T-shirt Souvenir", services: ["Jakarta Souvenir", "Coffee Raccee"])
    ]

    let otherServiceData: [ServiceItem] = [
        // Right Column Services (Grouping similar services)
        ServiceItem(iconName: "fork.knife", title: "RM Salira", services: ["Restaurant A", "Restaurant B", "Restaurant C"]),
        ServiceItem(iconName: "leaf.fill", title: "T-shirt Souvenir", services: ["Jakarta Souvenir", "Coffee Raccee"])
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 30) {
                    // MARK: - Journey Path Header (Current Location -> Destination)
                    HStack {
                        Text("Where you go")
                            .font(.title2)
                        Spacer()
                        Text("Going to go")
                            .font(.title2)
                    }
                    .padding(.bottom, 15)

                    // Displaying the current station name prominently
                    HStack {
                        Image(systemName: "mappin.and.ellipse") // Example icon for location
                            .foregroundColor(.red)
                        Text(currentStation.name)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                    }
                    // MARK: - Services Grid Layout (Simulating the columns in the screenshot)
                    VStack(spacing: 20) {
                        HStack(spacing: 40) { // Use HStack to place two vertical lists side-by-side

                            // Left Column Content
                            VStack(alignment: .leading, spacing: 15) {
                                ForEach(serviceData.indices, id: \.self) { index in
                                    ServiceCardView(serviceItem: serviceData[index])
                                }
                            }

                            // Right Column Content
                            VStack(alignment: .leading, spacing: 15) {
                                ForEach(otherServiceData.indices, id: \.self) { index in
                                    ServiceCardView(serviceItem: otherServiceData[index])
                                }
                            }
                        }
                    }
                }
                .padding() // Added padding around the content for better view structure
            }
            .navigationTitle("Services")
        }
    }
}

#Preview {
    ContentView()
}
