import Foundation
import SwiftUI

@MainActor
final class PortfolioViewModel: ObservableObject {
    @Published var assets: [Asset] = []
    @Published var searchText = ""
    @Published var selectedType: AssetType?

    var filteredAssets: [Asset] {
        var result = PortfolioData.search(searchText)
        if let type = selectedType {
            result = result.filter { $0.type == type }
        }
        return result.sorted { $0.change24h > $1.change24h }
    }

    var totalValue: Double {
        assets.reduce(0) { $0 + $1.price }
    }

    var totalChange: Double {
        assets.reduce(0) { $0 + $1.change24h }
    }

    var gainers: [Asset] {
        assets.filter { $0.change24h > 0 }
    }

    var losers: [Asset] {
        assets.filter { $0.change24h < 0 }
    }

    init() {
        assets = PortfolioData.assets
    }
}
