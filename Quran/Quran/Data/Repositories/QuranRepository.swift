import Foundation

final class QuranRepository {
    static let shared = QuranRepository()

    // Cached data
    private var verses: [Verse] = []
    private var surahs: [Surah] = []
    private var juzList: [Juz] = []
    private var translations: [Translation] = []

    // Indexed lookups for performance
    private var verseByID: [Int: Verse] = [:]
    private var versesBySurah: [Int: [Verse]] = [:]
    private var versesByPage: [Int: [Verse]] = [:]
    private var versesByJuz: [Int: [Verse]] = [:]
    private var translationByVerseID: [Int: Translation] = [:]

    private var isLoaded = false

    private init() {}

    // MARK: - Initialization

    func loadData() throws {
        guard !isLoaded else { return }

        // Load all data from JSON
        verses = try JSONDataSource.shared.loadVerses()
        surahs = try JSONDataSource.shared.loadSurahs()
        juzList = try JSONDataSource.shared.loadJuz()
        translations = try JSONDataSource.shared.loadTranslations()

        // Build indexes
        buildIndexes()

        isLoaded = true
    }

    private func buildIndexes() {
        // Index by verse ID
        verseByID = Dictionary(uniqueKeysWithValues: verses.map { ($0.id, $0) })

        // Index by surah number
        versesBySurah = Dictionary(grouping: verses, by: { $0.surahNumber })

        // Index by page number
        versesByPage = Dictionary(grouping: verses, by: { $0.pageNumber })

        // Index by juz number
        versesByJuz = Dictionary(grouping: verses, by: { $0.juzNumber })

        // Index translations
        translationByVerseID = Dictionary(uniqueKeysWithValues: translations.map { ($0.verseId, $0) })
    }

    // MARK: - Verse Queries

    func getVerse(byID id: Int) -> Verse? {
        verseByID[id]
    }

    func getVerse(surah: Int, verse: Int) -> Verse? {
        versesBySurah[surah]?.first(where: { $0.verseNumber == verse })
    }

    func getVerses(forPage page: Int) -> [Verse] {
        versesByPage[page] ?? []
    }

    func getVerses(forSurah surah: Int) -> [Verse] {
        versesBySurah[surah] ?? []
    }

    func getVerses(forJuz juz: Int) -> [Verse] {
        versesByJuz[juz] ?? []
    }

    // MARK: - Surah Queries

    func getSurah(byNumber number: Int) -> Surah? {
        surahs.first(where: { $0.number == number })
    }

    func getAllSurahs() -> [Surah] {
        surahs
    }

    // MARK: - Juz Queries

    func getJuz(byNumber number: Int) -> Juz? {
        juzList.first(where: { $0.number == number })
    }

    func getAllJuz() -> [Juz] {
        juzList
    }

    // MARK: - Translation Queries

    func getTranslation(forVerseID verseID: Int) -> Translation? {
        translationByVerseID[verseID]
    }

    // MARK: - Page Navigation

    func getPageNumber(forVerse verse: Verse) -> Int {
        verse.pageNumber
    }

    func getPageNumber(surah: Int, verse: Int) -> Int? {
        getVerse(surah: surah, verse: verse)?.pageNumber
    }
}
