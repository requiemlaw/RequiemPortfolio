import SwiftUI
import Charts

struct AssetDetailView: View {
    let asset: Asset

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                header
                PriceChart(asset: asset)
                    .frame(height: 220)
                    .padding(.horizontal)
                statsGrid
            }
            .padding(.vertical)
        }
        .navigationTitle(asset.symbol)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(spacing: 6) {
            Image(systemName: asset.type.iconName)
                .font(.largeTitle)
                .foregroundStyle(.blue)
            Text(asset.name)
                .font(.headline)
            HStack(spacing: 6) {
                Text(asset.type.displayName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                if asset.isLive {
                    Text("LIVE")
                        .font(.caption2.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(Color.green, in: Capsule())
                }
            }
            Text(asset.formattedPrice)
                .font(.system(size: 36, weight: .bold))
            Text(asset.changeText)
                .font(.headline)
                .foregroundStyle(asset.change24h >= 0 ? .green : .red)
        }
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            StatCard(title: "24s Değişim", value: asset.changeText,
                     color: asset.change24h >= 0 ? .green : .red)
            StatCard(title: "Tür", value: asset.type.displayName, color: .blue)
            StatCard(title: "Sembol", value: asset.symbol, color: .purple)
            StatCard(title: "Veri Noktası", value: "\(asset.history.count)", color: .orange)
        }
        .padding(.horizontal)
    }
}

private struct PriceChart: View {
    let asset: Asset

    private var data: [(Int, Double)] {
        Array(asset.history.enumerated().map { ($0.offset, $0.element) })
    }

    var body: some View {
        Chart(data, id: \.0) { index, value in
            LineMark(x: .value("Periyot", index), y: .value("Fiyat", value))
                .foregroundStyle(asset.change24h >= 0 ? .green : .red)
                .interpolationMethod(.catmullRom)
            AreaMark(x: .value("Periyot", index), y: .value("Fiyat", value))
                .foregroundStyle(
                    LinearGradient(
                        colors: [
                            (asset.change24h >= 0 ? Color.green : Color.red).opacity(0.3),
                            .clear
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
        .chartXAxis(.hidden)
        .chartYAxis {
            AxisMarks(position: .leading)
        }
    }
}

private struct StatCard: View {
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline)
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    NavigationStack {
        AssetDetailView(asset: PortfolioData.assets[0])
    }
}
