import Foundation

enum ProgressValidationError: LocalizedError {
    case movingBackward(current: Int, attempted: Int)
    case invalidVerseID(Int)
    case trackNotFound

    var errorDescription: String? {
        switch self {
        case .movingBackward(let current, let attempted):
            return "Tidak dapat mundur dari ayat \(current) ke ayat \(attempted). Hanya dapat melanjutkan bacaan ke depan."
        case .invalidVerseID(let id):
            return "Ayat dengan ID \(id) tidak ditemukan."
        case .trackNotFound:
            return "Track bacaan tidak ditemukan."
        }
    }
}

final class ProgressValidationService {

    // MARK: - Validation Rules

    /// Validates that new verse is after or equal to current verse
    func validateProgressMove(currentVerseID: Int, newVerseID: Int, allowOverride: Bool = false) throws {
        // Check if verses exist
        guard QuranRepository.shared.getVerse(byID: currentVerseID) != nil else {
            throw ProgressValidationError.invalidVerseID(currentVerseID)
        }

        guard QuranRepository.shared.getVerse(byID: newVerseID) != nil else {
            throw ProgressValidationError.invalidVerseID(newVerseID)
        }

        // Validate forward movement (unless override is allowed)
        if newVerseID < currentVerseID && !allowOverride {
            throw ProgressValidationError.movingBackward(current: currentVerseID, attempted: newVerseID)
        }
    }

    // MARK: - Progress Calculation

    func calculateSurahProgress(currentVerse: Verse) -> Double {
        guard let surah = QuranRepository.shared.getSurah(byNumber: currentVerse.surahNumber) else {
            return 0.0
        }

        return Double(currentVerse.verseNumber) / Double(surah.numberOfVerses)
    }

    func calculateJuzProgress(currentVerse: Verse) -> Double {
        guard let juz = QuranRepository.shared.getJuz(byNumber: currentVerse.juzNumber) else {
            return 0.0
        }

        let currentPage = currentVerse.pageNumber
        let totalPagesInJuz = juz.endPage - juz.startPage + 1
        let pagesRead = currentPage - juz.startPage + 1

        return Double(pagesRead) / Double(totalPagesInJuz)
    }

    func calculateOverallProgress(currentVerseID: Int) -> Double {
        return Double(currentVerseID) / Double(AppConstants.totalVerses)
    }
}
