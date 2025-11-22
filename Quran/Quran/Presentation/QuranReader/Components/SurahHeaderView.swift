import SwiftUI

struct SurahHeaderView: View {
    let surah: Surah

    var body: some View {
        VStack(spacing: 8) {
            // Arabic name
            Text(surah.arabicName)
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.appPrimaryText)

            // Latin name and info
            VStack(spacing: 4) {
                Text(surah.name)
                    .font(.headline)
                    .foregroundColor(.appPrimaryText)

                HStack(spacing: 8) {
                    Text(surah.translationId)
                        .font(.subheadline)
                        .foregroundColor(.appPrimaryText.opacity(0.8))

                    Text("•")
                        .foregroundColor(.appPrimaryText.opacity(0.5))

                    Text("\(surah.numberOfVerses) Ayat")
                        .font(.subheadline)
                        .foregroundColor(.appPrimaryText.opacity(0.8))

                    Text("•")
                        .foregroundColor(.appPrimaryText.opacity(0.5))

                    Text(surah.revelationType == "Mecca" ? "Makkiyyah" : "Madaniyyah")
                        .font(.subheadline)
                        .foregroundColor(.appPrimaryText.opacity(0.8))
                }
            }

            // Decorative divider
            Rectangle()
                .fill(Color.appAccent)
                .frame(height: 2)
                .frame(maxWidth: 100)
                .padding(.top, 4)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .padding(.horizontal)
        .background(
            Color.appAccent.opacity(0.1)
                .cornerRadius(12)
        )
    }
}
