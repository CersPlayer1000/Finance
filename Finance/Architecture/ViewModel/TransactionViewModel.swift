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
            transactions = fetched
            if let context = modelContext {
                for transaction in fetched {
                    context.insert(transaction)
                }
                try context.save()
            }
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
