import Foundation

/// Binance public API ticker response (24hr).
/// Docs: https://binance-docs.github.io/apidocs/spot/en/#24hr-ticker-price-change-statistics
struct BinanceTicker: Decodable {
    let symbol: String
    let lastPrice: String
    let priceChangePercent: String
    let highPrice: String
    let lowPrice: String
    let volume: String
}

enum MarketError: Error {
    case invalidResponse
    case network(Error)
}

final class MarketService {
    static let shared = MarketService()

    private let baseURL = "https://api.binance.com/api/v3/ticker/24hr"
    private let session = URLSession.shared

    /// Binance sembolü üretir: BTC -> BTCUSDT
    static func binanceSymbol(for assetSymbol: String) -> String {
        "\(assetSymbol.uppercased())USDT"
    }

    /// Tek seferde çoklu sembol için 24s ticker çeker.
    /// symbols parametresi JSON array formatında gönderilir.
    func fetchTickers(symbols: [String]) async throws -> [String: BinanceTicker] {
        guard !symbols.isEmpty else { return [:] }

        var components = URLComponents(string: baseURL)!
        let symbolsParam = "[" + symbols.map { "\"\($0)\"" }.joined(separator: ",") + "]"
        components.queryItems = [URLQueryItem(name: "symbols", value: symbolsParam)]

        guard let url = components.url else { throw MarketError.invalidResponse }

        do {
            let (data, response) = try await session.data(from: url)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
                throw MarketError.invalidResponse
            }
            let tickers = try JSONDecoder().decode([BinanceTicker].self, from: data)
            var map: [String: BinanceTicker] = [:]
            for ticker in tickers {
                map[ticker.symbol] = ticker
            }
            return map
        } catch let error as MarketError {
            throw error
        } catch {
            throw MarketError.network(error)
        }
    }
}
