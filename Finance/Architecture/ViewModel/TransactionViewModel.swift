import Foundation
import Combine
import SwiftData

class TransactionViewModel: ObservableObject {
    @Published var transactions: [Transaction] = []
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let apiService = MockAPIService()
    private let modelContext: ModelContext? // Injetado via Environment
    
    init(modelContext: ModelContext? = nil) {
        self.modelContext = modelContext
    }
    
    func loadTransactions() async {
        DispatchQueue.main.async { self.isLoading = true }
        do {
            let fetched = try await apiService.fetchTransactions()
            DispatchQueue.main.async {
                self.transactions = fetched
                self.isLoading = false
            }
            // Persiste localmente
            if let context = modelContext {
                for transaction in fetched {
                    context.insert(transaction)
                }
                try? context.save()
            }
        } catch {
            DispatchQueue.main.async {
                self.error = error
                self.isLoading = false
            }
        }
    }
    
    func performTransfer(amount: Double, toAccount: String) async -> Bool {
        do {
            let newTransaction = try await apiService.performTransfer(amount: amount, toAccount: toAccount)
            DispatchQueue.main.async {
                self.transactions.append(newTransaction)
            }
            // Persiste
            if let context = modelContext {
                context.insert(newTransaction)
                try? context.save()
            }
            return true
        } catch {
            DispatchQueue.main.async { self.error = error }
            return false
        }
    }
}
