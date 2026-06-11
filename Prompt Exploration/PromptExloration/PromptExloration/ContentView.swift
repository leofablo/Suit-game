//
//  ContentView.swift
//  PromptExloration
//
//  Created by Leo Fablo Silalahi on 29/04/26.
//

import SwiftUI

// MARK: - Model
enum MRTStation: String, CaseIterable, Identifiable {
    case a = "MRT A"
    case b = "MRT B"
    case c = "MRT C"
    case d = "MRT D"
    
    var id: String { rawValue }
}

// MARK: - ViewModel
@Observable
class MRTPickerViewModel {
    var selectedStation: MRTStation? = nil
    var searchText: String = ""
    
    var filteredStations: [MRTStation] {
        guard !searchText.isEmpty else { return MRTStation.allCases }
        return MRTStation.allCases.filter {
            $0.rawValue.localizedCaseInsensitiveContains(searchText)
        }
    }
}

// MARK: - View
struct MRTPickerView: View {
    @State private var viewModel = MRTPickerViewModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // Input field + picker
            HStack {
                Image(systemName: "tram.fill")
                    .foregroundStyle(.secondary)
                
                TextField("Search station...", text: $viewModel.searchText)
                    .autocorrectionDisabled()
                
                Spacer()
                
                Menu {
                    ForEach(viewModel.filteredStations) { station in
                        Button(station.rawValue) {
                            viewModel.selectedStation = station
                            viewModel.searchText = ""
                        }
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text(viewModel.selectedStation?.rawValue ?? "Select")
                            .foregroundStyle(viewModel.selectedStation == nil ? .secondary : .primary)
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .glassEffect(.regular.interactive())  // iOS 26 Liquid Glass
        }
        .padding()
    }
}
// MARK: - Main Content View
struct ContentView: View {
    var body: some View {
        MRTPickerView()
            .preferredColorScheme(.dark)  // Dark mode
    }
}

#Preview {
    ContentView()
}

