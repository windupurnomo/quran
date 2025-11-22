import Foundation
import Combine

final class SurahListViewModel: ObservableObject {
    @Published var surahs: [Surah] = []
    @Published var searchText = ""

    private let quranRepo = QuranRepository.shared

    init() {
        loadSurahs()
    }

    func loadSurahs() {
        surahs = quranRepo.getAllSurahs()
    }

    var filteredSurahs: [Surah] {
        if searchText.isEmpty {
            return surahs
        } else {
            return surahs.filter { surah in
                surah.name.localizedCaseInsensitiveContains(searchText) ||
                surah.translationId.localizedCaseInsensitiveContains(searchText) ||
                "\(surah.number)".contains(searchText)
            }
        }
    }
}
