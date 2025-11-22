import SwiftUI

struct JuzMarkerView: View {
    let juz: Juz

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "book.closed")
                .font(.title2)
                .foregroundColor(.appAccent)

            VStack(alignment: .leading, spacing: 2) {
                Text("Juz \(juz.number)")
                    .font(.headline)
                    .foregroundColor(.appPrimaryText)

                Text(juz.name)
                    .font(.subheadline)
                    .foregroundColor(.appPrimaryText.opacity(0.8))
            }

            Spacer()
        }
        .padding()
        .background(
            Color.appAccent.opacity(0.15)
                .cornerRadius(10)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.appAccent.opacity(0.3), lineWidth: 1)
        )
    }
}
