import Foundation
import os.log

enum Logger {
    private static let subsystem = "id.zcode.quran"

    static let app = OSLog(subsystem: subsystem, category: "app")
    static let data = OSLog(subsystem: subsystem, category: "data")
    static let ui = OSLog(subsystem: subsystem, category: "ui")

    static func log(_ message: String, log: OSLog? = nil, type: OSLogType = .default) {
        let targetLog = log ?? app
        os_log("%{public}@", log: targetLog, type: type, message)
    }

    static func error(_ message: String, log: OSLog? = nil) {
        let targetLog = log ?? app
        os_log("%{public}@", log: targetLog, type: .error, message)
    }

    static func debug(_ message: String, log: OSLog? = nil) {
        #if DEBUG
        let targetLog = log ?? app
        os_log("%{public}@", log: targetLog, type: .debug, message)
        #endif
    }
}
