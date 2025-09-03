import Foundation
import Combine
import SwiftData

@MainActor
class TransactionViewModel: ObservableObject {
    @Published var transactions: [Transaction] = []
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let apiService = MockAPIService()
    private let modelContext: ModelContext?
    
    init(modelContext: ModelContext? = nil) {
        self.modelContext = modelContext
    }
    
    func loadTransactions() async {
        DispatchQueue.main.async { [weak self] in
            self?.isLoading = true
        }
        do {
            let fetched = try await apiService.fetchTransactions()
            DispatchQueue.main.async { [weak self, fetched] in
                self?.transactions = fetched
                self?.isLoading = false
            }
            
            if let context = modelContext {
                for transaction in fetched {
                    context.insert(transaction)
                }
                try? context.save()
            }
        } catch {
            DispatchQueue.main.async { [weak self] in
                self?.error = error
                self?.isLoading = false
            }
        }
    }
    
    func performTransfer(amount: Double, toAccount: String) async -> Bool {
        do {
            let newTransaction = try await apiService.performTransfer(amount: amount, toAccount: toAccount)
            DispatchQueue.main.async { [weak self, newTransaction] in
                self?.transactions.append(newTransaction)
            }
            
            if let context = modelContext {
                context.insert(newTransaction)
                try? context.save()
            }
            return true
        } catch {
            DispatchQueue.main.async { [weak self] in
                self?.error = error
            }
            return false
        }
    }
}
