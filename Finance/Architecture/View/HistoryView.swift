import SwiftUI
import SwiftData

struct HistoryView: View {
    @Environment(\.modelContext) private var modelContext
    @StateObject private var viewModel: TransactionViewModel
    @Query(sort: \Transaction.date, order: .reverse) private var transactions: [Transaction]
    
    init() {
        _viewModel = StateObject(wrappedValue: TransactionViewModel(modelContext: nil))
    }
    
    var body: some View {
        List {
            ForEach(transactions) { transaction in
                TransactionView(transaction: transaction)
            }
        }
        .onAppear {
            Task {
                viewModel.modelContext = modelContext
                await viewModel.loadTransactions()
            }
        }
        .overlay {
            if viewModel.isLoading {
                ProgressView("Carregando histórico...")
            }
        }
    }
}

#Preview {
    HistoryView()
        .modelContainer(for: Transaction.self, inMemory: true)
}
