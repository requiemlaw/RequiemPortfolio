import SwiftUI
import Charts

struct PortfolioView: View {
    @ObservedObject var viewModel: PortfolioViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    SummaryCard(viewModel: viewModel)
                    MoversSection(title: "Yükselenler", assets: viewModel.gainers, isPositive: true)
                    MoversSection(title: "Düşenler", assets: viewModel.losers, isPositive: false)
                }
                .padding()
            }
            .navigationTitle("Requiem Portfolio")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

private struct SummaryCard: View {
    let viewModel: PortfolioViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Toplam Değer")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(viewModel.totalValue, format: .currency(code: "USD"))
                .font(.largeTitle.bold())

            HStack {
                Image(systemName: viewModel.totalChange >= 0 ? "arrow.up.right" : "arrow.down.right")
                Text(String(format: "%+.2f%%", viewModel.totalChange))
            }
            .font(.headline)
            .foregroundStyle(viewModel.totalChange >= 0 ? .green : .red)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct MoversSection: View {
    let title: String
    let assets: [Asset]
    let isPositive: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)

            if assets.isEmpty {
                Text("Veri yok")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                ForEach(assets.prefix(3)) { asset in
                    HStack {
                        Image(systemName: asset.type.iconName)
                            .foregroundStyle(isPositive ? .green : .red)
                            .frame(width: 24)
                        VStack(alignment: .leading) {
                            Text(asset.symbol).font(.subheadline.bold())
                            Text(asset.name).font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Text(asset.changeText)
                            .font(.subheadline.bold())
                            .foregroundStyle(isPositive ? .green : .red)
                    }
                }
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    PortfolioView(viewModel: PortfolioViewModel())
}
