import Foundation

struct QuranPageData {
    let pageNumber: Int
    let verses: [Verse]
    let translations: [Translation]

    // Helper to get translation for a verse
    func translation(for verse: Verse) -> Translation? {
        translations.first(where: { $0.verseId == verse.id })
    }
}

final class GetQuranPageUseCase {
    private let quranRepo = QuranRepository.shared

    func execute(pageNumber: Int) throws -> QuranPageData {
        // Validate page number
        guard pageNumber >= 1 && pageNumber <= AppConstants.totalPages else {
            throw NSError(domain: "GetQuranPageUseCase", code: 400, userInfo: [
                NSLocalizedDescriptionKey: "Nomor halaman harus antara 1-604"
            ])
        }

        // Get verses for page
        let verses = quranRepo.getVerses(forPage: pageNumber)

        // Get translations for all verses on page
        let translations = verses.compactMap { verse in
            quranRepo.getTranslation(forVerseID: verse.id)
        }

        return QuranPageData(
            pageNumber: pageNumber,
            verses: verses,
            translations: translations
        )
    }

    func execute(surah: Int, verse: Int) throws -> QuranPageData {
        guard let targetVerse = quranRepo.getVerse(surah: surah, verse: verse) else {
            throw NSError(domain: "GetQuranPageUseCase", code: 404, userInfo: [
                NSLocalizedDescriptionKey: "Surah \(surah) ayat \(verse) tidak ditemukan"
            ])
        }

        return try execute(pageNumber: targetVerse.pageNumber)
    }
}
