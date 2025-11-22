import Foundation
import Combine

@MainActor
final class QuranReaderViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var currentPage: Int
    @Published var pageData: QuranPageData?
    @Published var fontSize: CGFloat
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var showMarkProgressConfirmation = false
    @Published var selectedVerse: Verse?

    // MARK: - Dependencies

    private let getPageUseCase = GetQuranPageUseCase()
    private let markProgressUseCase = MarkProgressUseCase()
    private let quranRepo = QuranRepository.shared
    private var activeTrackID: UUID?

    // MARK: - Initialization

    init(initialPage: Int, activeTrackID: UUID?) {
        self.currentPage = initialPage
        self.activeTrackID = activeTrackID
        self.fontSize = CGFloat(UserDefaults.standard.float(forKey: AppConstants.UserDefaultsKeys.fontSize))

        if fontSize == 0 {
            fontSize = AppConstants.arabicFontSizeDefault
        }

        Task {
            await loadPage(currentPage)
        }
    }

    // MARK: - Data Loading

    func loadPage(_ pageNumber: Int) async {
        isLoading = true
        errorMessage = nil

        do {
            pageData = try getPageUseCase.execute(pageNumber: pageNumber)
            currentPage = pageNumber
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Navigation

    func nextPage() {
        guard currentPage < AppConstants.totalPages else { return }

        Task {
            await loadPage(currentPage + 1)
        }
    }

    func previousPage() {
        guard currentPage > 1 else { return }

        Task {
            await loadPage(currentPage - 1)
        }
    }

    func goToPage(_ page: Int) {
        Task {
            await loadPage(page)
        }
    }

    func goToSurah(_ surahNumber: Int, verse: Int = 1) {
        Task {
            do {
                let pageData = try getPageUseCase.execute(surah: surahNumber, verse: verse)
                await loadPage(pageData.pageNumber)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }

    // MARK: - Font Size

    func increaseFontSize() {
        guard fontSize < AppConstants.arabicFontSizeMax else { return }
        fontSize += 2
        saveFontSize()
    }

    func decreaseFontSize() {
        guard fontSize > AppConstants.arabicFontSizeMin else { return }
        fontSize -= 2
        saveFontSize()
    }

    private func saveFontSize() {
        UserDefaults.standard.set(Float(fontSize), forKey: AppConstants.UserDefaultsKeys.fontSize)
    }

    // MARK: - Mark Progress

    func handleVerseLongPress(_ verse: Verse) {
        selectedVerse = verse
        showMarkProgressConfirmation = true
    }

    func markProgressToSelectedVerse() {
        guard let verse = selectedVerse,
              let trackID = activeTrackID else {
            return
        }

        Task {
            do {
                try markProgressUseCase.execute(trackID: trackID, newVerseID: verse.id)
                // Success - will navigate back to home via view
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
