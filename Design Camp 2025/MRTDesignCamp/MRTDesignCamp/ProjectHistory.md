Create a complete SwiftUI iOS app with MVVM architecture. 
The app is an MRT (metro/subway) journey planner that recommends 
nearby places along the route. Generate a ready-to-open Xcode 
project including a valid file.

---

SCREENS & FLOW:

Screen 1 — Input Screen:
- Dark background (#0f1923)
- Two native iOS Menu pickers (not TextField):
  "Where you at" and "Going to"
- Stations: MRT Mandiri, MRT BNI City, MRT Sudirman, MRT Dukuh Atas
- Each picker excludes the station selected in the other
- A route preview strip appears (scrollable horizontal pills) 
  when both stations are selected
- "Find recommendations" button activates only when both 
  stations are selected and different
- Animated transition to Screen 2 on tap

Screen 2 — Journey Screen:
- Top: a header card showing "Where you at → Going to"
- Center: a Duolingo-style vertical zigzag path with circular 
  nodes alternating left and right of a dashed vertical line
- Each node represents a category: Coffee (purple #7c3aed), 
  Food (red #ef4444), Souvenir (blue #3b82f6)
- Node fill is a dark tint of the border color
- Node icon uses SF Symbols: cup.and.saucer.fill, fork.knife, bag.fill
- Tapping a node shows a small popup with the category name, 
  item count, and hint text
- Below the path: item name labels listed beside each node
- Top of path: origin station badge (green dot)
- Bottom of path: destination station badge (orange dot)
- Navigation bar: back/Change button (left), station count (center), 
  search icon (right, placeholder)
- Bottom toolbar: current station pill (left), list icon button (right)
- Tapping the list icon opens a bottom sheet (Screen 3)

Screen 3 — Nearby Sheet (bottom sheet):
- Drag handle at top
- Title "Near your stations" + X close button
- Segmented control with 3 segments: Coffee / Food / Souvenir
- Scrollable list grouped by station with sticky section headers
- Each card: category icon (colored), place name, star rating, 
  distance in Km, and a blue "View" button
- Sheet uses .presentationDetents([.medium, .large])

---

MVVM STRUCTURE — use exactly these files:

Models/ (pure Swift structs, no UI imports except Color)
  MRTStation.swift         — struct with id, name, subtitle
  RecommendationCategory.swift — enum: coffee/food/souvenir 
                                 with fillColor, borderColor, 
                                 iconColor, systemImage computed vars
  RecommendationItem.swift — struct with id, name, category, 
                             rating, distanceKm, stationID
  PathNode.swift           — struct with id, category, side 
                             (enum: left/right), stationID, items array
  StationRepository.swift  — protocol StationRepositoryProtocol 
                             + final class MockStationRepository 
                             with hardcoded data for all 4 stations 
                             (4 coffee, 4 food, 3 souvenir per station)
                             and pathNodes() func that alternates 
                             left/right sides per category

ViewModels/ (@MainActor, ObservableObject, no SwiftUI views)
  InputViewModel.swift     — @Published fromStation, toStation, canStart
                             Uses CombineLatest to derive canStart
                             availableFromStations and availableToStations 
                             exclude the other selection
                             routePreview computed var
  JourneyViewModel.swift   — init(from:to:repository:)
                             @Published selectedNode, showNearbySheet
                             routeStations computed from station index range
                             pathNodes loaded from repository
                             toggleNode() and openNearbySheet() actions
  NearbyViewModel.swift    — init(routeStations:repository:)
                             @Published selectedCategory
                             items(for:) and hasItems(for:) functions

Views/ (SwiftUI views, each owns or observes exactly one ViewModel)
  InputView.swift          — @StateObject InputViewModel
                             init(repository:onStart:) closure callback
  JourneyView.swift        — @StateObject JourneyViewModel
                             init(from:to:repository:onReset:)
                             Uses @ToolbarContentBuilder for nav items
  PathView.swift           — @ObservedObject JourneyViewModel
                             PathNodeRowView as sub-view
  NearbySheetView.swift    — @StateObject NearbyViewModel
                             init(routeStations:repository:onDismiss:)

Components/ (stateless, reusable)
  AppTheme.swift           — Color(hex:) extension + Color static vars:
                             appBg, appSurface, appSurface2, appBorder,
                             appTextPrimary, appTextSecondary, 
                             appGreen, appBlue, appOrange
  Components.swift         — StationMenuPicker, JourneyHeaderView,
                             StationBadgeView, PathNodeCircle,
                             NodeLabelListView, NodePopupView,
                             RecommendationCardView, DashedVerticalLine

MRTApp.swift               — @main MRTApp: App
                             RootCoordinatorView with @State 
                             fromStation, toStation, journeyActive
                             Routes between InputView and JourneyView
                             with .asymmetric slide transition

---

DESIGN TOKENS:
Background:       #0f1923
Surface:          #1a2535
Surface2:         #243550
Border:           #1f2937
Text primary:     #f9fafb
Text secondary:   #9ca3af
Green accent:     #22c55e
Blue accent:      #3b82f6
Orange accent:    #f97316

Coffee node — fill: #4b3060, border: #7c3aed, icon: #c4b5fd
Food node   — fill: #3b1e1e, border: #ef4444, icon: #fca5a5
Souvenir    — fill: #0f2045, border: #3b82f6, icon: #93c5fd

---

XCODE PROJECT REQUIREMENTS:
- Generate a valid project.pbxproj inside MRTApp.xcodeproj/
- Register ALL swift files in PBXSourcesBuildPhase
- Register subfolders as PBXGroups with correct relative paths
- IPHONEOS_DEPLOYMENT_TARGET = 17.0
- SWIFT_VERSION = 5.0
- PRODUCT_BUNDLE_IDENTIFIER = com.mrtapp.journey
- TARGETED_DEVICE_FAMILY = 1 (iPhone only)
- GENERATE_INFOPLIST_FILE = YES
- ENABLE_PREVIEWS = YES
- Include both Debug and Release configurations
- Output a zip file containing the MRTApp.xcodeproj folder 
  and MRTApp/ source folder so the user can double-click 
  the .xcodeproj to open directly in Xcode

---

RULES:
- preferredColorScheme(.dark) on root
- No storyboards, no UIKit
- No third-party packages
- Use Menu (not Picker with .menu style) for station selection
- Use .sheet with .presentationDetents([.medium, .large]) for nearby
- Use @ToolbarContentBuilder for navigation bar items
- StationRepository must be injected via protocol for testability
- Do not put business logic in Views
- Do not import SwiftUI in Model files (except Color for category colors)
