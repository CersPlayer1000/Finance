import SwiftUI

struct MainView: View {
    var body: some View {
        TabView {
            BalanceView()
                .tabItem { Label("Saldo", systemImage: "dollarsign.circle") }
            TransferView()
                .tabItem { Label("Transferir", systemImage: "arrow.right.arrow.left") }
            HistoryView()
                .tabItem { Label("Histórico", systemImage: "clock") }
        }
    }
}
