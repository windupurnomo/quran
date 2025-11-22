import Foundation

final class ManageReadingTracksUseCase {
    private let trackRepo = ReadingTrackRepository.shared

    // MARK: - Get Tracks

    func getAllTracks() throws -> [ReadingTrack] {
        try trackRepo.getAllTracks()
    }

    func getActiveTrack() throws -> ReadingTrack? {
        try trackRepo.getActiveTrack()
    }

    // MARK: - Create Track

    func createTrack(name: String, description: String? = nil) throws -> ReadingTrack {
        try trackRepo.createTrack(name: name, description: description, initialVerseID: 1)
    }

    // MARK: - Update Track

    func updateTrack(id: UUID, name: String?, description: String?) throws {
        guard let track = try trackRepo.getTrack(byID: id) else {
            throw ProgressValidationError.trackNotFound
        }

        try trackRepo.updateTrack(track, name: name, description: description)
    }

    func setActiveTrack(id: UUID) throws {
        // Verify track exists
        guard try trackRepo.getTrack(byID: id) != nil else {
            throw ProgressValidationError.trackNotFound
        }

        // Save to UserDefaults
        UserDefaults.standard.set(id.uuidString, forKey: AppConstants.UserDefaultsKeys.activeReadingTrackID)
    }

    // MARK: - Delete Track

    func deleteTrack(id: UUID) throws {
        guard let track = try trackRepo.getTrack(byID: id) else {
            throw ProgressValidationError.trackNotFound
        }

        // If deleting active track, clear active status
        let activeID = UserDefaults.standard.string(forKey: AppConstants.UserDefaultsKeys.activeReadingTrackID)
        if activeID == id.uuidString {
            UserDefaults.standard.removeObject(forKey: AppConstants.UserDefaultsKeys.activeReadingTrackID)
        }

        try trackRepo.deleteTrack(track)
    }
}
