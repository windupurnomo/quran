import Foundation

struct AppConfiguration {
    static func validateDataFiles() -> Bool {
        let files = ["verse", "surah", "juz", "translation-id"]
        return files.allSatisfy { filename in
            Bundle.main.url(forResource: filename, withExtension: "json") != nil
        }
    }

    static func initializeApp() {
        // Load Quran data on app launch
        do {
            try QuranRepository.shared.loadData()
            Logger.log("Quran data loaded successfully")
        } catch {
            Logger.error("Failed to load Quran data: \(error.localizedDescription)")
        }
    }
}
