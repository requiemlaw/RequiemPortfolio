import Foundation

enum PortfolioData {
    static let assets: [Asset] = [
        Asset(
            symbol: "THYAO",
            name: "Türk Hava Yolları",
            type: .stock,
            price: 312.50,
            change24h: 1.84,
            history: [288, 295, 291, 298, 305, 300, 312, 308, 315, 312.5]
        ),
        Asset(
            symbol: "GARAN",
            name: "Garanti BBVA",
            type: .stock,
            price: 128.40,
            change24h: -0.62,
            history: [135, 132, 130, 129, 131, 127, 130, 128, 129, 128.4]
        ),
        Asset(
            symbol: "BTC",
            name: "Bitcoin",
            type: .crypto,
            price: 97420,
            change24h: 3.21,
            history: [91000, 93500, 92800, 95200, 96800, 94100, 97200, 98100, 96500, 97420]
        ),
        Asset(
            symbol: "ETH",
            name: "Ethereum",
            type: .crypto,
            price: 3412.75,
            change24h: -1.45,
            history: [3550, 3480, 3600, 3520, 3390, 3450, 3380, 3420, 3390, 3412.75]
        ),
        Asset(
            symbol: "AFO",
            name: "AtaPortföy Birinci Değişken Fon",
            type: .fund,
            price: 4.86,
            change24h: 0.42,
            history: [4.71, 4.74, 4.72, 4.78, 4.80, 4.77, 4.81, 4.83, 4.84, 4.86]
        ),
        Asset(
            symbol: "GLD",
            name: "SPDR Gold Shares",
            type: .commodity,
            price: 238.60,
            change24h: 0.18,
            history: [234, 235.5, 236.2, 235.1, 237, 236.4, 237.8, 238, 238.2, 238.6]
        ),
        Asset(
            symbol: "ASELS",
            name: "Aselsan",
            type: .stock,
            price: 74.90,
            change24h: 2.37,
            history: [70.5, 72, 71.2, 73.5, 72.8, 74, 73.1, 74.5, 74.2, 74.9]
        ),
        Asset(
            symbol: "DOGE",
            name: "Dogecoin",
            type: .crypto,
            price: 0.318,
            change24h: 5.67,
            history: [0.29, 0.30, 0.295, 0.305, 0.31, 0.30, 0.312, 0.315, 0.312, 0.318]
        )
    ]

    static func search(_ query: String) -> [Asset] {
        let q = query.trimmingCharacters(in: .whitespaces).lowercased()
        guard !q.isEmpty else { return assets }
        return assets.filter {
            $0.name.lowercased().contains(q) || $0.symbol.lowercased().contains(q)
        }
    }
}
