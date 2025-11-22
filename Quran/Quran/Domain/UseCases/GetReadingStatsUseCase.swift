import Foundation

struct ReadingStats {
    let totalPagesRead: Int
    let totalSessionsCount: Int
    let averagePagesPerDay: Double
    let currentStreak: Int // days
    let longestStreak: Int // days
    let todayPagesRead: Int
    let weekPagesRead: Int
    let monthPagesRead: Int
}

struct DailyReading {
    let date: Date
    let pagesRead: Int
}

final class GetReadingStatsUseCase {
    private let trackRepo = ReadingTrackRepository.shared

    func execute(trackID: UUID) throws -> ReadingStats {
        guard let track = try trackRepo.getTrack(byID: trackID) else {
            throw ProgressValidationError.trackNotFound
        }

        let sessions = try trackRepo.getSessions(for: track)

        // Calculate total pages
        let totalPages = sessions.reduce(0) { $0 + Int($1.pagesRead) }

        // Calculate time-based stats
        let calendar = Calendar.current
        let now = Date()

        let todayStart = calendar.startOfDay(for: now)
        let weekStart = calendar.date(byAdding: .day, value: -7, to: now)!
        let monthStart = calendar.date(byAdding: .day, value: -30, to: now)!

        let todayPages = sessions.filter { $0.timestamp ?? Date() >= todayStart }
            .reduce(0) { $0 + Int($1.pagesRead) }

        let weekPages = sessions.filter { $0.timestamp ?? Date() >= weekStart }
            .reduce(0) { $0 + Int($1.pagesRead) }

        let monthPages = sessions.filter { $0.timestamp ?? Date() >= monthStart }
            .reduce(0) { $0 + Int($1.pagesRead) }

        // Calculate average (total pages / days since creation)
        let daysSinceCreation = calendar.dateComponents([.day], from: track.createdAt ?? now, to: now).day ?? 1
        let average = Double(totalPages) / Double(max(daysSinceCreation, 1))

        // Calculate streaks
        let (currentStreak, longestStreak) = calculateStreaks(from: sessions, calendar: calendar)

        return ReadingStats(
            totalPagesRead: totalPages,
            totalSessionsCount: sessions.count,
            averagePagesPerDay: average,
            currentStreak: currentStreak,
            longestStreak: longestStreak,
            todayPagesRead: todayPages,
            weekPagesRead: weekPages,
            monthPagesRead: monthPages
        )
    }

    func getDailyReadings(trackID: UUID, days: Int = 30) throws -> [DailyReading] {
        guard let track = try trackRepo.getTrack(byID: trackID) else {
            throw ProgressValidationError.trackNotFound
        }

        let sessions = try trackRepo.getSessions(for: track)
        let calendar = Calendar.current

        // Group by day
        let grouped = Dictionary(grouping: sessions) { session -> Date in
            calendar.startOfDay(for: session.timestamp ?? Date())
        }

        // Convert to DailyReading
        return grouped.map { date, sessions in
            let totalPages = sessions.reduce(0) { $0 + Int($1.pagesRead) }
            return DailyReading(date: date, pagesRead: totalPages)
        }
        .sorted { $0.date > $1.date }
        .prefix(days)
        .map { $0 }
    }

    // MARK: - Private Helpers

    private func calculateStreaks(from sessions: [ReadingSession], calendar: Calendar) -> (current: Int, longest: Int) {
        guard !sessions.isEmpty else { return (0, 0) }

        // Get unique days with reading
        let daysWithReading = Set(sessions.compactMap { session in
            guard let timestamp = session.timestamp else { return nil }
            return calendar.startOfDay(for: timestamp)
        }).sorted(by: >)

        guard !daysWithReading.isEmpty else { return (0, 0) }

        var currentStreak = 0
        var longestStreak = 0
        var tempStreak = 1

        let today = calendar.startOfDay(for: Date())

        // Check if today or yesterday has reading (current streak)
        if daysWithReading.first == today ||
           daysWithReading.first == calendar.date(byAdding: .day, value: -1, to: today) {
            currentStreak = 1

            // Count consecutive days
            for i in 1..<daysWithReading.count {
                let diff = calendar.dateComponents([.day], from: daysWithReading[i], to: daysWithReading[i-1]).day ?? 0
                if diff == 1 {
                    currentStreak += 1
                } else {
                    break
                }
            }
        }

        // Calculate longest streak
        for i in 1..<daysWithReading.count {
            let diff = calendar.dateComponents([.day], from: daysWithReading[i], to: daysWithReading[i-1]).day ?? 0
            if diff == 1 {
                tempStreak += 1
                longestStreak = max(longestStreak, tempStreak)
            } else {
                tempStreak = 1
            }
        }

        longestStreak = max(longestStreak, tempStreak, currentStreak)

        return (currentStreak, longestStreak)
    }
}
