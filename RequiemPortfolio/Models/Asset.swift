import Foundation

enum AssetType: String, CaseIterable, Identifiable {
    case stock
    case crypto
    case fund
    case commodity

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .stock: return "Hisse"
        case .crypto: return "Kripto"
        case .fund: return "Fon"
        case .commodity: return "Emtia"
        }
    }

    var iconName: String {
        switch self {
        case .stock: return "chart.line.uptrend.xyaxis"
        case .crypto: return "bitcoinsign.circle"
        case .fund: return "building.columns"
        case .commodity: return "shippingbox"
        }
    }
}

struct Asset: Identifiable, Hashable {
    let id = UUID()
    let symbol: String
    let name: String
    let type: AssetType
    var price: Double
    var change24h: Double
    var history: [Double]
    var isLive: Bool = false

    var formattedPrice: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: price)) ?? "$\(price)"
    }

    var changeText: String {
        let sign = change24h >= 0 ? "+" : ""
        return "\(sign)\(String(format: "%.2f", change24h))%"
    }
}
