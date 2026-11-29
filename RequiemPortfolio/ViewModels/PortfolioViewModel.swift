import Foundation
import SwiftUI

@MainActor
final class PortfolioViewModel: ObservableObject {
    @Published var assets: [Asset] = []
    @Published var searchText = ""
    @Published var selectedType: AssetType?
    @Published var isLoading = false
    @Published var isLive = false
    @Published var lastUpdated: Date?

    private let marketService = MarketService.shared

    var filteredAssets: [Asset] {
        var result = assets
        let query = searchText.trimmingCharacters(in: .whitespaces).lowercased()
        if !query.isEmpty {
            result = result.filter {
                $0.name.lowercased().contains(query) || $0.symbol.lowercased().contains(query)
            }
        }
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
        Task { await refresh() }
    }

    /// Binance'den kripto varlıkların canlı 24s verisini çeker.
    /// Hisse/fon/emtia mock data olarak kalır (Binance kapsamı dışı).
    func refresh() async {
        isLoading = true
        defer { isLoading = false }

        let cryptoSymbols = assets
            .filter { $0.type == .crypto }
            .map { MarketService.binanceSymbol(for: $0.symbol) }

        do {
            let tickers = try await marketService.fetchTickers(symbols: cryptoSymbols)

            for index in assets.indices where assets[index].type == .crypto {
                let binanceSymbol = MarketService.binanceSymbol(for: assets[index].symbol)
                guard let ticker = tickers[binanceSymbol],
                      let price = Double(ticker.lastPrice),
                      let change = Double(ticker.priceChangePercent) else { continue }

                assets[index].price = price
                assets[index].change24h = change
                assets[index].history.append(price)
                if assets[index].history.count > 30 {
                    assets[index].history.removeFirst(assets[index].history.count - 30)
                }
                assets[index].isLive = true
            }

            isLive = true
            lastUpdated = Date()
        } catch {
            // API erişilemezse mock data ile devam et
            isLive = false
        }
    }
}
