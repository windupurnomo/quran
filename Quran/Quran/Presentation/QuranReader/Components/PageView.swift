import SwiftUI

struct PageView: View {
    let pageData: QuranPageData
    let fontSize: CGFloat
    let onVerseHold: (Verse) -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Verses with inline headers and markers
                LazyVStack(spacing: 8) {
                    ForEach(Array(pageData.verses.enumerated()), id: \.element.id) { index, verse in
                        // Show Juz marker if this is the start of a new juz
                        if isJuzStart(verse: verse, previousVerse: index > 0 ? pageData.verses[index - 1] : nil) {
                            if let juz = QuranRepository.shared.getJuz(byNumber: verse.juzNumber) {
                                JuzMarkerView(juz: juz)
                                    .padding(.horizontal)
                                    .padding(.top, index == 0 ? 16 : 8)
                                    .padding(.bottom, 8)
                            }
                        }

                        // Show Surah header if this is verse 1
                        if verse.verseNumber == 1 {
                            if let surah = QuranRepository.shared.getSurah(byNumber: verse.surahNumber) {
                                SurahHeaderView(surah: surah)
                                    .padding(.horizontal)
                                    .padding(.top, index == 0 ? 16 : 8)
                                    .padding(.bottom, 8)
                            }
                        }

                        VerseView(
                            verse: verse,
                            translation: pageData.translation(for: verse),
                            fontSize: fontSize
                        )
                        .onLongPressGesture {
                            onVerseHold(verse)
                        }

                        Divider()
                            .padding(.horizontal)
                    }
                }
                .padding()
            }
        }
        .background(Color.appBackground)
    }

    // Helper function to detect juz start
    private func isJuzStart(verse: Verse, previousVerse: Verse?) -> Bool {
        guard let previous = previousVerse else {
            // First verse on page - check if it's the first verse of a juz
            let juzVerses = QuranRepository.shared.getVerses(forJuz: verse.juzNumber)
            return juzVerses.first?.id == verse.id
        }
        // Check if juz number changed from previous verse
        return verse.juzNumber != previous.juzNumber
    }
}
