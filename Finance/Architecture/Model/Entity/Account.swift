import Foundation
import SwiftData

@Model
final class Account: Codable, Sendable {
    var id: UUID
    var accountNumber: String
    var balance: Double
    var ownerName: String
    
    init(id: UUID = UUID(), accountNumber: String, balance: Double, ownerName: String) {
        self.id = id
        self.accountNumber = accountNumber
        self.balance = balance
        self.ownerName = ownerName
    }
    
    enum CodingKeys: String, CodingKey {
        case id, accountNumber, balance, ownerName
    }
    
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        accountNumber = try container.decode(String.self, forKey: .accountNumber)
        balance = try container.decode(Double.self, forKey: .balance)
        ownerName = try container.decode(String.self, forKey: .ownerName)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(accountNumber, forKey: .accountNumber)
        try container.encode(balance, forKey: .balance)
        try container.encode(ownerName, forKey: .ownerName)
    }
}
