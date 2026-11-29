import SwiftUI

struct AssetListView: View {
    @ObservedObject var viewModel: PortfolioViewModel

    var body: some View {
        NavigationStack {
            List {
                ForEach(AssetType.allCases) { type in
                    Section {
                        if filteredAssets(for: type).isEmpty {
                            Text("Sonuç yok")
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(filteredAssets(for: type)) { asset in
                                NavigationLink(value: asset) {
                                    AssetRow(asset: asset)
                                }
                            }
                        }
                    } header: {
                        HStack {
                            Label(type.displayName, systemImage: type.iconName)
                            Spacer()
                            Text("\(filteredAssets(for: type).count)")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Varlıklar")
            .searchable(text: $viewModel.searchText, prompt: "Sembol veya isim ara")
            .refreshable { await viewModel.refresh() }
            .navigationDestination(for: Asset.self) { asset in
                AssetDetailView(asset: asset)
            }
        }
    }

    private func filteredAssets(for type: AssetType) -> [Asset] {
        viewModel.filteredAssets.filter { $0.type == type }
    }
}

private struct AssetRow: View {
    let asset: Asset

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: asset.type.iconName)
                .font(.title3)
                .foregroundStyle(.blue)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 6) {
                    Text(asset.symbol)
                        .font(.headline)
                    if asset.isLive {
                        Text("LIVE")
                            .font(.caption2.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 5)
                            .padding(.vertical, 2)
                            .background(Color.green, in: Capsule())
                    }
                }
                Text(asset.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text(asset.formattedPrice)
                    .font(.subheadline.bold())
                Text(asset.changeText)
                    .font(.caption.bold())
                    .foregroundStyle(asset.change24h >= 0 ? .green : .red)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    AssetListView(viewModel: PortfolioViewModel())
}
