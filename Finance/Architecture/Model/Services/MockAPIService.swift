import Foundation

class MockAPIService {
    private let mockBalanceJSON = """
    {
        "id": "679E1CF8-47D9-4EE2-8D3C-F13A6F12F762",
        "accountNumber": "123456",
        "balance": 1000.0,
        "ownerName": "Usuário Teste"
    }
    """
    
    private let mockTransactionsJSON = """
    [
        {
            "id": "06EF1A91-AD55-4191-94D8-8473881ED177",
            "amount": 200.0,
            "date": "2025-09-01T10:00:00Z",
            "fromAccount": "123456",
            "toAccount": "654321",
            "descriptions": "Transferência recebida"
        },
        {
            "id": "3FF3D55A-710E-4CAB-9B19-BCF3079F34B0",
            "amount": -100.0,
            "date": "2025-09-02T14:00:00Z",
            "fromAccount": "123456",
            "toAccount": "987654",
            "descriptions": "Transferência enviada"
        }
    ]
    """
    
    func fetchBalance() async throws -> Account {
        let data = mockBalanceJSON.data(using: .utf8)!
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(Account.self, from: data)
    }
    
    func fetchTransactions() async throws -> [Transaction] {
        let data = mockTransactionsJSON.data(using: .utf8)!
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode([Transaction].self, from: data)
    }
    
    func performTransfer(amount: Double, toAccount: String) async throws -> Transaction {
        if amount <= 0 { throw NSError(domain: "Invalid amount", code: 1) }
        return Transaction(amount: -amount, fromAccount: "123456", toAccount: toAccount, descriptions: "Transferência realizada")
    }
}
