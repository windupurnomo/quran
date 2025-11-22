import Foundation

struct Verse: Identifiable, Codable {
    let id: Int
    let surahNumber: Int
    let verseNumber: Int
    let arabicText: String
    let juzNumber: Int
    let pageNumber: Int

    // Computed property for unique identifier
    var surahVerseKey: String {
        "\(surahNumber):\(verseNumber)"
    }
}
