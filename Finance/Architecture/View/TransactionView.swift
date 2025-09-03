import SwiftUI

struct TransactionView: View {
    let transaction: Transaction
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(transaction.descriptions)
                    .font(.headline)
                Text(transaction.date, format: .dateTime)
                    .font(.subheadline)
            }
            Spacer()
            Text(String(format: "R$ %.2f", transaction.amount))
                .foregroundColor(transaction.amount > 0 ? .green : .red)
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(8)
    }
}

#Preview {
    TransactionView(transaction: Transaction(amount: -100.0, fromAccount: "123456", toAccount: "987654", descriptions: "Transferência enviada"))
        .modelContainer(for: Transaction.self, inMemory: true)
}
