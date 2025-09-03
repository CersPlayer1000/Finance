import Testing
@testable import Finance

struct FinanceTests {
    
    @Test func testFetchBalance() async throws {
        let service = MockAPIService()
        let account = try await service.fetchBalance()
        #expect(account.balance == 1000.0)
    }
    
    @Test func testPerformTransfer() async throws {
        let service = MockAPIService()
        let transaction = try await service.performTransfer(amount: 50.0, toAccount: "654321")
        #expect(transaction.amount == -50.0)
    }
    
    @Test func testInvalidTransfer() async throws {
        let service = MockAPIService()
        await #expect(throws: Error.self) {
            try await service.performTransfer(amount: -10.0, toAccount: "654321")
        }
    }
}
