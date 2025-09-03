import SwiftUI

struct BalanceView: View {
    @StateObject private var viewModel = BalanceViewModel()
    
    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView("Carregando saldo...")
            } else if let account = viewModel.account {
                Text("Saldo: R$ \(account.balance, specifier: "%.2f")")
                    .font(.largeTitle)
                Text("Conta: \(account.accountNumber)")
                    .font(.subheadline)
            } else if let error = viewModel.error {
                Text("Erro: \(error.localizedDescription)")
                    .foregroundColor(.red)
            }
        }
        .onAppear {
            Task { await viewModel.loadBalance() }
        }
    }
}

#Preview {
    BalanceView()
        .modelContainer(for: Account.self, inMemory: true)
}
