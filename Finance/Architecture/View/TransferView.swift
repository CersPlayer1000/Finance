import SwiftUI

struct TransferView: View {
    @StateObject private var viewModel = TransactionViewModel()
    @State private var amount: String = ""
    @State private var toAccount: String = ""
    @State private var success: Bool = false
    
    var body: some View {
        Form {
            TextField("Valor (ex.: 100.00)", text: $amount)
            TextField("Conta destino", text: $toAccount)
            Button("Transferir") {
                if let amt = Double(amount) {
                    Task {
                        success = await viewModel.performTransfer(amount: amt, toAccount: toAccount)
                    }
                }
            }
            if success {
                Text("Transferência realizada com sucesso!")
                    .foregroundColor(.green)
            }
            if let error = viewModel.error {
                Text("Erro: \(error.localizedDescription)")
                    .foregroundColor(.red)
            }
        }
    }
}
