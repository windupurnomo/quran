import CoreData

final class ReadingTrackRepository {
    static let shared = ReadingTrackRepository()

    private let coreDataManager = CoreDataManager.shared

    private init() {}

    // MARK: - Create

    @discardableResult
    func createTrack(name: String, description: String? = nil, initialVerseID: Int = 1) throws -> ReadingTrack {
        let context = coreDataManager.viewContext
        let track = ReadingTrack(context: context)

        track.id = UUID()
        track.name = name
        track.desc = description
        track.createdAt = Date()
        track.lastReadAt = Date()
        track.lastReadVerseID = Int64(initialVerseID)

        try coreDataManager.saveContext()
        return track
    }

    // MARK: - Read

    func getAllTracks() throws -> [ReadingTrack] {
        let request: NSFetchRequest<ReadingTrack> = ReadingTrack.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \ReadingTrack.lastReadAt, ascending: false)]
        return try coreDataManager.viewContext.fetch(request)
    }

    func getTrack(byID id: UUID) throws -> ReadingTrack? {
        let request: NSFetchRequest<ReadingTrack> = ReadingTrack.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
        return try coreDataManager.viewContext.fetch(request).first
    }

    func getActiveTrack() throws -> ReadingTrack? {
        let activeID = UserDefaults.standard.string(forKey: AppConstants.UserDefaultsKeys.activeReadingTrackID)

        if let idString = activeID, let uuid = UUID(uuidString: idString) {
            return try getTrack(byID: uuid)
        }

        // Fallback: return most recently used track
        return try getAllTracks().first
    }

    // MARK: - Update

    func updateTrackProgress(trackID: UUID, newVerseID: Int) throws {
        guard let track = try getTrack(byID: trackID) else {
            throw NSError(domain: "ReadingTrackRepository", code: 404, userInfo: [NSLocalizedDescriptionKey: "Track not found"])
        }

        track.lastReadVerseID = Int64(newVerseID)
        track.lastReadAt = Date()

        try coreDataManager.saveContext()
    }

    func updateTrack(_ track: ReadingTrack, name: String? = nil, description: String? = nil) throws {
        if let name = name {
            track.name = name
        }
        if let description = description {
            track.desc = description
        }

        try coreDataManager.saveContext()
    }

    // MARK: - Delete

    func deleteTrack(_ track: ReadingTrack) throws {
        let context = coreDataManager.viewContext
        context.delete(track)
        try coreDataManager.saveContext()
    }

    // MARK: - Sessions

    func createSession(for track: ReadingTrack, startVerseID: Int, endVerseID: Int) throws {
        let context = coreDataManager.viewContext
        let session = ReadingSession(context: context)

        session.id = UUID()
        session.timestamp = Date()
        session.startVerseID = Int64(startVerseID)
        session.endVerseID = Int64(endVerseID)

        // Calculate pages read
        let startPage = QuranRepository.shared.getVerse(byID: startVerseID)?.pageNumber ?? 1
        let endPage = QuranRepository.shared.getVerse(byID: endVerseID)?.pageNumber ?? 1
        session.pagesRead = Int16(endPage - startPage + 1)

        session.track = track

        try coreDataManager.saveContext()
    }

    func getSessions(for track: ReadingTrack, limit: Int? = nil) throws -> [ReadingSession] {
        let request: NSFetchRequest<ReadingSession> = ReadingSession.fetchRequest()
        request.predicate = NSPredicate(format: "track == %@", track)
        request.sortDescriptors = [NSSortDescriptor(keyPath: \ReadingSession.timestamp, ascending: false)]

        if let limit = limit {
            request.fetchLimit = limit
        }

        return try coreDataManager.viewContext.fetch(request)
    }
}
