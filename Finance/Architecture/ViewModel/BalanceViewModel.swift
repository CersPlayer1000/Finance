import Foundation
import Combine

class BalanceViewModel: ObservableObject {
    @Published var account: Account?
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let apiService = MockAPIService()
    
    func loadBalance() async {
        DispatchQueue.main.async { self.isLoading = true }
        do {
            let fetchedAccount = try await apiService.fetchBalance()
            DispatchQueue.main.async {
                self.account = fetchedAccount
                self.isLoading = false
            }
        } catch {
            DispatchQueue.main.async {
                self.error = error
                self.isLoading = false
            }
        }
    }
}
