import Foundation

/// Quick validation tests for development
struct ValidationTests {

    static func runAllTests() {
        print("🧪 Running Validation Tests...")

        testDataFilesExist()
        testJSONLoading()
        testQuranRepository()

        print("✅ All validation tests passed!\n")
    }

    private static func testDataFilesExist() {
        print("📂 Testing data files...")
        assert(AppConfiguration.validateDataFiles(), "❌ Data files not found!")
        print("  ✓ All 4 JSON files found")
    }

    private static func testJSONLoading() {
        print("📖 Testing JSON loading...")

        do {
            let verses = try JSONDataSource.shared.loadVerses()
            assert(verses.count == 6236, "❌ Expected 6236 verses, got \(verses.count)")
            print("  ✓ Loaded \(verses.count) verses")

            let surahs = try JSONDataSource.shared.loadSurahs()
            assert(surahs.count == 114, "❌ Expected 114 surahs, got \(surahs.count)")
            print("  ✓ Loaded \(surahs.count) surahs")

            let juzList = try JSONDataSource.shared.loadJuz()
            assert(juzList.count == 30, "❌ Expected 30 juz, got \(juzList.count)")
            print("  ✓ Loaded \(juzList.count) juz")

            let translations = try JSONDataSource.shared.loadTranslations()
            assert(translations.count > 0, "❌ No translations loaded")
            print("  ✓ Loaded \(translations.count) translations")

        } catch {
            fatalError("❌ JSON loading failed: \(error)")
        }
    }

    private static func testQuranRepository() {
        print("🗄️ Testing Quran Repository...")

        do {
            try QuranRepository.shared.loadData()

            // Test verse lookup
            guard let verse = QuranRepository.shared.getVerse(surah: 1, verse: 1) else {
                fatalError("❌ Failed to get Al-Fatihah verse 1")
            }
            assert(verse.arabicText.contains("بِسْمِ"), "❌ Verse text incorrect")
            print("  ✓ Verse lookup working (1:1)")

            // Test page lookup
            let pageVerses = QuranRepository.shared.getVerses(forPage: 1)
            assert(!pageVerses.isEmpty, "❌ Page 1 has no verses")
            print("  ✓ Page lookup working (page 1 has \(pageVerses.count) verses)")

            // Test translation
            if QuranRepository.shared.getTranslation(forVerseID: 1) != nil {
                print("  ✓ Translation lookup working")
            } else {
                print("  ⚠️ Translation not found for verse 1")
            }

            // Test surah
            guard let surah = QuranRepository.shared.getSurah(byNumber: 1) else {
                fatalError("❌ Failed to get Al-Fatihah")
            }
            assert(surah.name == "Al-Fatihah", "❌ Surah name incorrect")
            print("  ✓ Surah lookup working (\(surah.name))")

        } catch {
            fatalError("❌ Repository test failed: \(error)")
        }
    }
}
