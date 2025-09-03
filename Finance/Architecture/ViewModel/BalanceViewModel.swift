import Foundation
import Combine

@MainActor
class BalanceViewModel: ObservableObject {
    @Published var account: Account?
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let apiService = MockAPIService()
    
    func loadBalance() async {
        DispatchQueue.main.async { [weak self] in
            self?.isLoading = true
        }
        do {
            let fetchedAccount = try await apiService.fetchBalance()
            DispatchQueue.main.async { [weak self, fetchedAccount] in
                self?.account = fetchedAccount
                self?.isLoading = false
            }
        } catch {
            DispatchQueue.main.async { [weak self] in
                self?.error = error
                self?.isLoading = false
            }
        }
    }
}
