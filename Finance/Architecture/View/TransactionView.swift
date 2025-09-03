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
            Text(String(format: "%.2f", transaction.amount))
                .foregroundColor(transaction.amount > 0 ? .green : .red)
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(8)
    }
}
