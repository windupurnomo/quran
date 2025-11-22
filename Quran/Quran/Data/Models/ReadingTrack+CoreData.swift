import Foundation
import CoreData

@objc(ReadingTrack)
public class ReadingTrack: NSManagedObject {
    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var desc: String?
    @NSManaged public var createdAt: Date?
    @NSManaged public var lastReadAt: Date?
    @NSManaged public var lastReadVerseID: Int64
    @NSManaged public var sessions: NSSet?
}

extension ReadingTrack {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<ReadingTrack> {
        return NSFetchRequest<ReadingTrack>(entityName: "ReadingTrack")
    }

    @objc(addSessionsObject:)
    @NSManaged public func addToSessions(_ value: ReadingSession)

    @objc(removeSessionsObject:)
    @NSManaged public func removeFromSessions(_ value: ReadingSession)

    @objc(addSessions:)
    @NSManaged public func addToSessions(_ values: NSSet)

    @objc(removeSessions:)
    @NSManaged public func removeFromSessions(_ values: NSSet)
}
