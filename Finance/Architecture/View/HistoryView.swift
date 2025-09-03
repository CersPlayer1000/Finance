import SwiftUI
import SwiftData

struct HistoryView: View {
    @Environment(\.modelContext) private var modelContext
    @StateObject private var viewModel = TransactionViewModel()
    @Query private var transactions: [Transaction]
    
    var body: some View {
        List {
            ForEach(transactions) { transaction in
                TransactionView(transaction: transaction)
            }
        }
        .onAppear {
            Task { await viewModel.loadTransactions() }
        }
        .overlay {
            if viewModel.isLoading {
                ProgressView("Carregando histórico...")
            }
        }
    }
}
