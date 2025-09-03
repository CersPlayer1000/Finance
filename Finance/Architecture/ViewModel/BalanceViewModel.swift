import Foundation
import Combine

@MainActor
class BalanceViewModel: ObservableObject {
    @Published var account: Account?
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let apiService = MockAPIService()
    
    func loadBalance() async {
        isLoading = true
        do {
            let fetchedAccount = try await apiService.fetchBalance()
            account = fetchedAccount
            isLoading = false
        } catch {
            self.error = error
            isLoading = false
        }
    }
}
