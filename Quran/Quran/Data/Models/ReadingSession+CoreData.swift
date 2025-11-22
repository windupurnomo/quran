import Foundation
import CoreData

@objc(ReadingSession)
public class ReadingSession: NSManagedObject {
    @NSManaged public var id: UUID?
    @NSManaged public var timestamp: Date?
    @NSManaged public var startVerseID: Int64
    @NSManaged public var endVerseID: Int64
    @NSManaged public var pagesRead: Int16
    @NSManaged public var track: ReadingTrack?
}

extension ReadingSession {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<ReadingSession> {
        return NSFetchRequest<ReadingSession>(entityName: "ReadingSession")
    }
}
