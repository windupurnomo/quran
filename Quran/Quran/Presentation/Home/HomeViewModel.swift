import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var activeTrack: ReadingTrack?
    @Published var stats: ReadingStats?
    @Published var dailyReadings: [DailyReading] = []
    @Published var lastReadVerse: Verse?
    @Published var isLoading = false
    @Published var errorMessage: String?

    // MARK: - Use Cases

    private let manageTracksUseCase = ManageReadingTracksUseCase()
    private let getStatsUseCase = GetReadingStatsUseCase()
    private let quranRepo = QuranRepository.shared

    // MARK: - Initialization

    init() {
        Task {
            await loadData()
        }
    }

    // MARK: - Data Loading

    func loadData() async {
        isLoading = true
        errorMessage = nil

        do {
            // Get active track
            activeTrack = try manageTracksUseCase.getActiveTrack()

            // If no active track, create default one
            if activeTrack == nil {
                activeTrack = try manageTracksUseCase.createTrack(
                    name: "Bacaan Saya",
                    description: "Track bacaan utama"
                )
                try manageTracksUseCase.setActiveTrack(id: activeTrack!.id!)
            }

            // Load stats
            if let trackID = activeTrack?.id {
                stats = try getStatsUseCase.execute(trackID: trackID)
                dailyReadings = try getStatsUseCase.getDailyReadings(trackID: trackID, days: 30)
            }

            // Load last read verse
            if let lastReadID = activeTrack?.lastReadVerseID {
                lastReadVerse = quranRepo.getVerse(byID: Int(lastReadID))
            }

        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Actions

    func refreshData() {
        Task {
            await loadData()
        }
    }

    // MARK: - Computed Properties

    var lastReadDisplayText: String {
        guard let verse = lastReadVerse,
              let surah = quranRepo.getSurah(byNumber: verse.surahNumber) else {
            return "Belum ada bacaan"
        }

        return "\(surah.name) ayat \(verse.verseNumber) (Halaman \(verse.pageNumber))"
    }

    var progressPercentage: Double {
        guard let verse = lastReadVerse else { return 0.0 }
        return (Double(verse.id) / Double(AppConstants.totalVerses)) * 100
    }
}
