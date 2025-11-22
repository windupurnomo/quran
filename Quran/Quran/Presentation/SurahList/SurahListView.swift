import SwiftUI

struct SurahListView: View {
    @StateObject private var viewModel = SurahListViewModel()
    @Environment(\.dismiss) private var dismiss

    let onSurahSelected: (Int) -> Void

    var body: some View {
        List {
            ForEach(viewModel.filteredSurahs) { surah in
                SurahRow(surah: surah)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        onSurahSelected(surah.number)
                        dismiss()
                    }
            }
        }
        .searchable(text: $viewModel.searchText, prompt: "Cari surah...")
        .navigationTitle("Pilih Surah")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SurahRow: View {
    let surah: Surah

    var body: some View {
        HStack(spacing: 16) {
            // Surah Number
            Text("\(surah.number)")
                .font(.headline)
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Circle().fill(Color.appAccent))

            // Surah Info
            VStack(alignment: .leading, spacing: 4) {
                Text(surah.name)
                    .font(.headline)
                    .foregroundColor(.appPrimaryText)

                HStack {
                    Text(surah.translationId)
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("•")
                        .foregroundColor(.secondary)

                    Text("\(surah.numberOfVerses) ayat")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("•")
                        .foregroundColor(.secondary)

                    Text(surah.revelationType == "Mecca" ? "Makkiyah" : "Madaniyah")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            // Arabic Name
            Text(surah.arabicName)
                .font(.title3)
                .foregroundColor(.appAccent)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        SurahListView { _ in }
    }
}
