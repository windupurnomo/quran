import Foundation

final class MarkProgressUseCase {
    private let trackRepo = ReadingTrackRepository.shared
    private let validationService = ProgressValidationService()

    func execute(trackID: UUID, newVerseID: Int, allowOverride: Bool = false) throws {
        // Get track
        guard let track = try trackRepo.getTrack(byID: trackID) else {
            throw ProgressValidationError.trackNotFound
        }

        let currentVerseID = Int(track.lastReadVerseID)

        // Validate move
        try validationService.validateProgressMove(
            currentVerseID: currentVerseID,
            newVerseID: newVerseID,
            allowOverride: allowOverride
        )

        // Create reading session
        try trackRepo.createSession(
            for: track,
            startVerseID: currentVerseID,
            endVerseID: newVerseID
        )

        // Update track progress
        try trackRepo.updateTrackProgress(trackID: trackID, newVerseID: newVerseID)
    }
}
