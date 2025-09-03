import Foundation
import SwiftData

@Model
final class Transaction: Codable, Sendable {
    var id: UUID
    var amount: Double
    var date: Date
    var fromAccount: String
    var toAccount: String
    var descriptions: String
    
    init(id: UUID = UUID(), amount: Double, date: Date = Date(), fromAccount: String, toAccount: String, descriptions: String) {
        self.id = id
        self.amount = amount
        self.date = date
        self.fromAccount = fromAccount
        self.toAccount = toAccount
        self.descriptions = descriptions
    }
    
    enum CodingKeys: String, CodingKey {
        case id, amount, date, fromAccount, toAccount, descriptions
    }
    
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        amount = try container.decode(Double.self, forKey: .amount)
        date = try container.decode(Date.self, forKey: .date)
        fromAccount = try container.decode(String.self, forKey: .fromAccount)
        toAccount = try container.decode(String.self, forKey: .toAccount)
        descriptions = try container.decode(String.self, forKey: .descriptions)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(amount, forKey: .amount)
        try container.encode(date, forKey: .date)
        try container.encode(fromAccount, forKey: .fromAccount)
        try container.encode(toAccount, forKey: .toAccount)
        try container.encode(descriptions, forKey: .descriptions)
    }
}
