import Foundation

enum JSONDataSourceError: Error {
    case fileNotFound(String)
    case decodingFailed(String)
}

final class JSONDataSource {
    static let shared = JSONDataSource()

    private init() {}

    // MARK: - Generic JSON Loading

    func load<T: Decodable>(_ type: T.Type, from filename: String) throws -> T {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            throw JSONDataSourceError.fileNotFound(filename)
        }

        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw JSONDataSourceError.decodingFailed("\(filename): \(error.localizedDescription)")
        }
    }

    // MARK: - Specific Loaders

    func loadVerses() throws -> [Verse] {
        try load([Verse].self, from: "verse")
    }

    func loadSurahs() throws -> [Surah] {
        try load([Surah].self, from: "surah")
    }

    func loadJuz() throws -> [Juz] {
        try load([Juz].self, from: "juz")
    }

    func loadTranslations() throws -> [Translation] {
        try load([Translation].self, from: "translation-id")
    }
}
