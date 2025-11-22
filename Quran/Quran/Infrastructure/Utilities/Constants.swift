import Foundation

enum AppConstants {
    // Quran Structure
    static let totalPages = 604
    static let totalSurahs = 114
    static let totalJuz = 30
    static let totalVerses = 6236

    // Typography
    static let arabicFontSizeDefault: CGFloat = 24
    static let arabicFontSizeMin: CGFloat = 18
    static let arabicFontSizeMax: CGFloat = 32
    static let arabicLineHeight: CGFloat = 1.8

    static let headingFontSizeLarge: CGFloat = 28
    static let headingFontSizeMedium: CGFloat = 22
    static let headingFontSizeSmall: CGFloat = 18
    static let bodyFontSize: CGFloat = 16
    static let bodyLineHeight: CGFloat = 1.5

    // User Defaults Keys
    enum UserDefaultsKeys {
        static let fontSize = "app.fontSize"
        static let isDarkMode = "app.isDarkMode"
        static let keepScreenAwake = "app.keepScreenAwake"
        static let activeReadingTrackID = "app.activeReadingTrackID"
    }

    // Navigation
    static let navigationAnimationDuration: Double = 0.3
}
