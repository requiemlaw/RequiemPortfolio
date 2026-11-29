import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = PortfolioViewModel()

    var body: some View {
        TabView {
            PortfolioView(viewModel: viewModel)
                .tabItem {
                    Label("Portföy", systemImage: "chart.pie.fill")
                }

            AssetListView(viewModel: viewModel)
                .tabItem {
                    Label("Varlıklar", systemImage: "list.bullet")
                }
        }
        .tint(.blue)
    }
}

#Preview {
    ContentView()
}
