import Foundation
import Combine
import SwiftData

@MainActor
class TransactionViewModel: ObservableObject {
    @Published var transactions: [Transaction] = []
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let apiService = MockAPIService()
    var modelContext: ModelContext?
    
    init(modelContext: ModelContext?) {
        self.modelContext = modelContext
    }
    
    func loadTransactions() async {
        isLoading = true
        do {
            let fetched = try await apiService.fetchTransactions()
            if let context = modelContext {
                let existingIds = try context.fetch(FetchDescriptor<Transaction>()).map {
                    $0.id
                }
                for transaction in fetched where !existingIds.contains(transaction.id) {
                    context.insert(transaction)
                }
                try context.save()
            }
            transactions = fetched
            isLoading = false
        } catch {
            self.error = error
            isLoading = false
        }
    }
    
    func performTransfer(amount: Double, toAccount: String) async -> Bool {
        do {
            let newTransaction = try await apiService.performTransfer(amount: amount, toAccount: toAccount)
            transactions.append(newTransaction)
            if let context = modelContext {
                context.insert(newTransaction)
                try context.save()
            }
            try await apiService.updateBalance(after: newTransaction)
            return true
        } catch {
            self.error = error
            return false
        }
    }
}
