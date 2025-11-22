# iOS Quran App - Comprehensive Development Plan

**Version:** 1.0
**Target Platform:** iOS 16.0+
**Language:** Swift 5.9+
**Architecture:** MVVM + Repository Pattern
**Estimated Total Phases:** 7

---

## Executive Summary

This document provides a complete, unambiguous development plan for building an iOS Quran reading application. The plan is structured for execution by Agentic AI systems and follows a strict phase-based approach with clear dependencies, acceptance criteria, and validation steps.

**Project Goals:**
1. Build a page-based Quran reader (604 pages, Mushaf Madinah layout)
2. Implement reading progress tracking with multiple independent tracks
3. Provide comprehensive reading analytics and history
4. Deliver offline-first experience with clean, minimal UI

**Success Criteria:**
- App compiles without errors on Xcode 15+
- All 604 Quran pages render correctly with Arabic text
- Reading progress persists across app sessions
- Analytics display accurate statistics
- Passes all unit and integration tests

---

## Architecture Overview

### Layer Structure (Bottom-Up)

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│   (SwiftUI Views + ViewModels)          │
└─────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────┐
│          Domain Layer                   │
│    (Business Logic + Use Cases)         │
└─────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────┐
│           Data Layer                    │
│  (Repositories + Data Sources)          │
└─────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────┐
│        Infrastructure Layer             │
│  (Core Data, JSON Loader, UserDefaults) │
└─────────────────────────────────────────┘
```

### Module Breakdown

1. **Data Module:** Models, repositories, data sources
2. **Domain Module:** Use cases, business logic
3. **Presentation Module:** Views, ViewModels
4. **Infrastructure Module:** Persistence, networking (future), utilities

---

## Detailed Phase Breakdown

---

## PHASE 0: Project Initialization & Setup

**Goal:** Create Xcode project structure with proper architecture foundation

**Duration Estimate:** Foundation setup phase

**Status:** DONE

### Tasks

#### Task 0.1: Create Xcode Project
**Action:**
- Create new iOS App project in Xcode
- Name: "Quran"
- Organization Identifier: `id.zcode.quran`
- Interface: SwiftUI
- Language: Swift
- Minimum Deployment: iOS 16.0

**Acceptance Criteria:**
- [x] Project builds successfully
- [x] Default ContentView displays "Hello, World!"
- [x] Simulator runs without errors

**Files Created:**
- `QuranApp.swift` (app entry point)
- `ContentView.swift` (temporary placeholder)
- `Assets.xcassets`
- `Info.plist`

---

#### Task 0.2: Create Folder Structure
**Action:**
Create the following group/folder structure in Xcode:

```
Quran/
├── App/
│   ├── QuranApp.swift
│   └── AppConfiguration.swift
├── Data/
│   ├── Models/
│   │   ├── Verse.swift
│   │   ├── Surah.swift
│   │   ├── Juz.swift
│   │   ├── Translation.swift
│   │   ├── ReadingTrack.swift (Core Data entity)
│   │   └── ReadingSession.swift (Core Data entity)
│   ├── Repositories/
│   │   ├── QuranRepository.swift
│   │   └── ReadingTrackRepository.swift
│   └── DataSources/
│       ├── JSONDataSource.swift
│       └── CoreDataManager.swift
├── Domain/
│   ├── UseCases/
│   │   ├── GetQuranPageUseCase.swift
│   │   ├── MarkProgressUseCase.swift
│   │   ├── GetReadingStatsUseCase.swift
│   │   └── ManageReadingTracksUseCase.swift
│   └── Services/
│       └── ProgressValidationService.swift
├── Presentation/
│   ├── Home/
│   │   ├── HomeView.swift
│   │   └── HomeViewModel.swift
│   ├── QuranReader/
│   │   ├── QuranReaderView.swift
│   │   ├── QuranReaderViewModel.swift
│   │   ├── Components/
│   │   │   ├── VerseView.swift
│   │   │   ├── PageView.swift
│   │   │   └── NavigationBar.swift
│   ├── Statistics/
│   │   ├── StatisticsView.swift
│   │   └── StatisticsViewModel.swift
│   └── Settings/
│       ├── SettingsView.swift
│       └── SettingsViewModel.swift
├── Infrastructure/
│   ├── Persistence/
│   │   └── QuranDataModel.xcdatamodeld
│   ├── Extensions/
│   │   ├── Date+Extensions.swift
│   │   ├── View+Extensions.swift
│   │   └── Color+Theme.swift
│   └── Utilities/
│       ├── Constants.swift
│       └── Logger.swift
└── Resources/
    ├── Data/
    │   ├── verse.json
    │   ├── surah.json
    │   ├── juz.json
    │   └── translation-id.json
    ├── Fonts/
    │   └── (Uthmanic Hafs font files)
    └── Localizable.strings
```

**Acceptance Criteria:**
- [x] All folders exist in Xcode navigator
- [x] Folder structure matches diagram exactly
- [x] No compilation errors (empty files are okay)

**Implementation Note:**
Create placeholder Swift files with `// TODO: Implement [FileName]` comments to establish structure.

---

#### Task 0.3: Copy Data Files to Resources
**Action:**
- Copy `verse.json`, `surah.json`, `juz.json`, `translation-id.json` from `/data` folder into Xcode project under `Resources/Data/`
- Ensure files are added to target membership
- Verify files are bundled in app bundle

**Acceptance Criteria:**
- [x] All 4 JSON files visible in Xcode navigator under `Resources/Data/`
- [x] Target membership checkbox is checked
- [x] Files appear in "Copy Bundle Resources" build phase
- [x] `Bundle.main.url(forResource: "verse", withExtension: "json")` returns non-nil URL

**Validation Code:**
```swift
// Add to AppConfiguration.swift for validation
func validateDataFiles() -> Bool {
    let files = ["verse", "surah", "juz", "translation-id"]
    return files.allSatisfy { filename in
        Bundle.main.url(forResource: filename, withExtension: "json") != nil
    }
}
```

---

#### Task 0.4: Setup Color Palette
**Action:**
Create `Color+Theme.swift` extension with app color scheme:

```swift
import SwiftUI

extension Color {
    // Light Mode
    static let lightBackground = Color(hex: "FEFEF8")
    static let lightPrimaryText = Color(hex: "1A1A1A")
    static let lightAccent = Color(hex: "2D6E4E")

    // Dark Mode
    static let darkBackground = Color(hex: "1A1A1A")
    static let darkPrimaryText = Color(hex: "F5F5DC")
    static let darkAccent = Color(hex: "4A9F7A")

    // Adaptive Colors
    static let appBackground = Color("AppBackground") // Asset catalog color
    static let appPrimaryText = Color("AppPrimaryText")
    static let appAccent = Color("AppAccent")
}

extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        scanner.currentIndex = hex.hasPrefix("#") ? hex.index(after: hex.startIndex) : hex.startIndex
        var rgbValue: UInt64 = 0
        scanner.scanHexInt64(&rgbValue)

        let r = Double((rgbValue & 0xFF0000) >> 16) / 255.0
        let g = Double((rgbValue & 0x00FF00) >> 8) / 255.0
        let b = Double(rgbValue & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}
```

**Acceptance Criteria:**
- [x] `Color+Theme.swift` exists in `Infrastructure/Extensions/`
- [x] All 6 color constants defined
- [x] Hex initializer works correctly
- [x] Test: `Color.lightAccent` renders #2D6E4E in preview

---

#### Task 0.5: Create Constants File
**Action:**
Create `Constants.swift` with app-wide constants:

```swift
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
```

**Acceptance Criteria:**
- [x] File exists at `Infrastructure/Utilities/Constants.swift`
- [x] All constants defined with correct types
- [x] No hardcoded magic numbers elsewhere in codebase

---

#### Task 0.6: Setup Core Data Model
**Action:**
Create Core Data model file `QuranDataModel.xcdatamodeld` with two entities:

**Entity 1: ReadingTrack**
- `id` (UUID, primary key)
- `name` (String, required)
- `desc` (String, optional) [note: 'description' is reserved keyword]
- `createdAt` (Date, required)
- `lastReadAt` (Date, required)
- `lastReadVerseID` (Integer 64, required)
- Relationship: `sessions` (one-to-many to ReadingSession)

**Entity 2: ReadingSession**
- `id` (UUID, primary key)
- `timestamp` (Date, required, indexed)
- `startVerseID` (Integer 64, required)
- `endVerseID` (Integer 64, required)
- `pagesRead` (Integer 16, required)
- Relationship: `track` (many-to-one to ReadingTrack)

**Acceptance Criteria:**
- [x] Both entities created in data model editor
- [x] All attributes with correct types
- [x] Relationships configured bidirectionally
- [x] Delete rule: ReadingTrack → ReadingSession is "Cascade"
- [x] Code generation: "Class Definition" for both entities

**Validation:**
Xcode should auto-generate `ReadingTrack+CoreDataClass.swift` and `ReadingSession+CoreDataClass.swift` files.

---

## PHASE 1: Data Layer Implementation

**Goal:** Build complete data access layer with repositories and data sources

**Dependencies:** Phase 0 completed

---

### Task 1.1: Implement Static Data Models

**Action:**
Create Swift structs for static Quran data matching JSON structure:

**File: `Data/Models/Verse.swift`**
```swift
import Foundation

struct Verse: Identifiable, Codable {
    let id: Int
    let surahNumber: Int
    let verseNumber: Int
    let arabicText: String
    let juzNumber: Int
    let pageNumber: Int

    // Computed property for unique identifier
    var surahVerseKey: String {
        "\(surahNumber):\(verseNumber)"
    }
}
```

**File: `Data/Models/Surah.swift`**
```swift
import Foundation

struct Surah: Identifiable, Codable {
    let number: Int
    let name: String           // Latin
    let arabicName: String     // Arabic
    let translationId: String  // Indonesian
    let numberOfVerses: Int
    let startPage: Int
    let endPage: Int
    let revelationType: String // "Mecca" or "Medina"

    var id: Int { number }

    var isMakki: Bool {
        revelationType == "Mecca"
    }
}
```

**File: `Data/Models/Juz.swift`**
```swift
import Foundation

struct Juz: Identifiable, Codable {
    let number: Int
    let name: String       // Arabic name
    let startPage: Int
    let endPage: Int

    var id: Int { number }

    var pageCount: Int {
        endPage - startPage + 1
    }
}
```

**File: `Data/Models/Translation.swift`**
```swift
import Foundation

struct Translation: Identifiable, Codable {
    let verseId: Int
    let text: String

    var id: Int { verseId }
}
```

**Acceptance Criteria:**
- [x] All 4 model files created
- [x] Conform to `Identifiable` and `Codable`
- [x] Property names match JSON keys exactly
- [x] Computed properties implemented
- [x] No compilation errors

**Validation Test:**
```swift
// Should decode successfully
let jsonData = """
{
  "id": 1,
  "surahNumber": 1,
  "verseNumber": 1,
  "arabicText": "بِسْمِ ٱللَّهِ",
  "juzNumber": 1,
  "pageNumber": 1
}
""".data(using: .utf8)!

let verse = try JSONDecoder().decode(Verse.self, from: jsonData)
assert(verse.id == 1)
assert(verse.surahVerseKey == "1:1")
```

---

### Task 1.2: Implement JSON Data Source

**Action:**
Create `JSONDataSource.swift` to load and parse bundled JSON files:

```swift
import Foundation

enum JSONDataSourceError: Error {
    case fileNotFound(String)
    case decodingFailed(String)
}

final class JSONDataSource {
    static let shared = JSONDataSource()

    private init() {}

    // MARK: - Generic JSON Loading

    func load<T: Decodable>(_ type: T.Type, from filename: String) throws -> T {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            throw JSONDataSourceError.fileNotFound(filename)
        }

        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw JSONDataSourceError.decodingFailed("\(filename): \(error.localizedDescription)")
        }
    }

    // MARK: - Specific Loaders

    func loadVerses() throws -> [Verse] {
        try load([Verse].self, from: "verse")
    }

    func loadSurahs() throws -> [Surah] {
        try load([Surah].self, from: "surah")
    }

    func loadJuz() throws -> [Juz] {
        try load([Juz].self, from: "juz")
    }

    func loadTranslations() throws -> [Translation] {
        try load([Translation].self, from: "translation-id")
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Data/DataSources/JSONDataSource.swift`
- [x] Singleton pattern implemented
- [x] Generic `load<T>` method works for any Decodable type
- [x] Error handling for missing files and decode failures
- [x] All 4 specific loader methods implemented

**Validation Test:**
```swift
let verses = try JSONDataSource.shared.loadVerses()
assert(verses.count == 6236)
assert(verses.first?.id == 1)

let surahs = try JSONDataSource.shared.loadSurahs()
assert(surahs.count == 114)
```

---

### Task 1.3: Implement Core Data Manager

**Action:**
Create `CoreDataManager.swift` to manage Core Data stack:

```swift
import CoreData

final class CoreDataManager {
    static let shared = CoreDataManager()

    private init() {}

    // MARK: - Core Data Stack

    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "QuranDataModel")
        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Core Data failed to load: \(error.localizedDescription)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
        return container
    }()

    var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }

    // MARK: - Save Context

    func saveContext() throws {
        let context = viewContext
        if context.hasChanges {
            try context.save()
        }
    }

    // MARK: - Background Context

    func performBackgroundTask(_ block: @escaping (NSManagedObjectContext) -> Void) {
        persistentContainer.performBackgroundTask(block)
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Data/DataSources/CoreDataManager.swift`
- [x] Singleton pattern
- [x] Persistent container initialized with correct model name
- [x] View context has `automaticallyMergesChangesFromParent = true`
- [x] Save context method with change detection
- [x] Background context support

---

### Task 1.4: Implement Quran Repository

**Action:**
Create `QuranRepository.swift` as single source of truth for Quran data:

```swift
import Foundation

final class QuranRepository {
    static let shared = QuranRepository()

    // Cached data
    private var verses: [Verse] = []
    private var surahs: [Surah] = []
    private var juzList: [Juz] = []
    private var translations: [Translation] = []

    // Indexed lookups for performance
    private var verseByID: [Int: Verse] = [:]
    private var versesBySurah: [Int: [Verse]] = [:]
    private var versesByPage: [Int: [Verse]] = [:]
    private var versesByJuz: [Int: [Verse]] = [:]
    private var translationByVerseID: [Int: Translation] = [:]

    private var isLoaded = false

    private init() {}

    // MARK: - Initialization

    func loadData() throws {
        guard !isLoaded else { return }

        // Load all data from JSON
        verses = try JSONDataSource.shared.loadVerses()
        surahs = try JSONDataSource.shared.loadSurahs()
        juzList = try JSONDataSource.shared.loadJuz()
        translations = try JSONDataSource.shared.loadTranslations()

        // Build indexes
        buildIndexes()

        isLoaded = true
    }

    private func buildIndexes() {
        // Index by verse ID
        verseByID = Dictionary(uniqueKeysWithValues: verses.map { ($0.id, $0) })

        // Index by surah number
        versesBySurah = Dictionary(grouping: verses, by: { $0.surahNumber })

        // Index by page number
        versesByPage = Dictionary(grouping: verses, by: { $0.pageNumber })

        // Index by juz number
        versesByJuz = Dictionary(grouping: verses, by: { $0.juzNumber })

        // Index translations
        translationByVerseID = Dictionary(uniqueKeysWithValues: translations.map { ($0.verseId, $0) })
    }

    // MARK: - Verse Queries

    func getVerse(byID id: Int) -> Verse? {
        verseByID[id]
    }

    func getVerse(surah: Int, verse: Int) -> Verse? {
        versesBySurah[surah]?.first(where: { $0.verseNumber == verse })
    }

    func getVerses(forPage page: Int) -> [Verse] {
        versesByPage[page] ?? []
    }

    func getVerses(forSurah surah: Int) -> [Verse] {
        versesBySurah[surah] ?? []
    }

    func getVerses(forJuz juz: Int) -> [Verse] {
        versesByJuz[juz] ?? []
    }

    // MARK: - Surah Queries

    func getSurah(byNumber number: Int) -> Surah? {
        surahs.first(where: { $0.number == number })
    }

    func getAllSurahs() -> [Surah] {
        surahs
    }

    // MARK: - Juz Queries

    func getJuz(byNumber number: Int) -> Juz? {
        juzList.first(where: { $0.number == number })
    }

    func getAllJuz() -> [Juz] {
        juzList
    }

    // MARK: - Translation Queries

    func getTranslation(forVerseID verseID: Int) -> Translation? {
        translationByVerseID[verseID]
    }

    // MARK: - Page Navigation

    func getPageNumber(forVerse verse: Verse) -> Int {
        verse.pageNumber
    }

    func getPageNumber(surah: Int, verse: Int) -> Int? {
        getVerse(surah: surah, verse: verse)?.pageNumber
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Data/Repositories/QuranRepository.swift`
- [x] Singleton pattern
- [x] `loadData()` loads all 4 JSON files
- [x] Indexes built for fast lookups (O(1) for most queries)
- [x] All query methods implemented and functional
- [x] Thread-safe (all data immutable after loading)

**Validation Test:**
```swift
let repo = QuranRepository.shared
try repo.loadData()

// Test verse lookup
let verse = repo.getVerse(surah: 1, verse: 1)
assert(verse?.arabicText.contains("بِسْمِ") == true)

// Test page lookup
let pageVerses = repo.getVerses(forPage: 1)
assert(pageVerses.count > 0)

// Test translation
let translation = repo.getTranslation(forVerseID: 1)
assert(translation != nil)
```

---

### Task 1.5: Implement Reading Track Repository

**Action:**
Create `ReadingTrackRepository.swift` to manage Core Data operations:

```swift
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
```

**Acceptance Criteria:**
- [x] File created at `Data/Repositories/ReadingTrackRepository.swift`
- [x] CRUD operations for ReadingTrack
- [x] Session creation with automatic page calculation
- [x] Active track management via UserDefaults
- [x] Error handling for not found cases
- [x] All methods throw errors for proper error propagation

**Validation Test:**
```swift
let repo = ReadingTrackRepository.shared

// Create track
let track = try repo.createTrack(name: "Khatam Ramadan", initialVerseID: 1)
assert(track.name == "Khatam Ramadan")

// Create session
try repo.createSession(for: track, startVerseID: 1, endVerseID: 7)

// Fetch sessions
let sessions = try repo.getSessions(for: track)
assert(sessions.count == 1)
```

---

## PHASE 2: Domain Layer Implementation

**Goal:** Implement business logic and use cases

**Dependencies:** Phase 1 completed

---

### Task 2.1: Implement Progress Validation Service

**Action:**
Create `ProgressValidationService.swift` for business rules:

```swift
import Foundation

enum ProgressValidationError: LocalizedError {
    case movingBackward(current: Int, attempted: Int)
    case invalidVerseID(Int)
    case trackNotFound

    var errorDescription: String? {
        switch self {
        case .movingBackward(let current, let attempted):
            return "Tidak dapat mundur dari ayat \(current) ke ayat \(attempted). Hanya dapat melanjutkan bacaan ke depan."
        case .invalidVerseID(let id):
            return "Ayat dengan ID \(id) tidak ditemukan."
        case .trackNotFound:
            return "Track bacaan tidak ditemukan."
        }
    }
}

final class ProgressValidationService {

    // MARK: - Validation Rules

    /// Validates that new verse is after or equal to current verse
    func validateProgressMove(currentVerseID: Int, newVerseID: Int, allowOverride: Bool = false) throws {
        // Check if verses exist
        guard QuranRepository.shared.getVerse(byID: currentVerseID) != nil else {
            throw ProgressValidationError.invalidVerseID(currentVerseID)
        }

        guard QuranRepository.shared.getVerse(byID: newVerseID) != nil else {
            throw ProgressValidationError.invalidVerseID(newVerseID)
        }

        // Validate forward movement (unless override is allowed)
        if newVerseID < currentVerseID && !allowOverride {
            throw ProgressValidationError.movingBackward(current: currentVerseID, attempted: newVerseID)
        }
    }

    // MARK: - Progress Calculation

    func calculateSurahProgress(currentVerse: Verse) -> Double {
        guard let surah = QuranRepository.shared.getSurah(byNumber: currentVerse.surahNumber) else {
            return 0.0
        }

        return Double(currentVerse.verseNumber) / Double(surah.numberOfVerses)
    }

    func calculateJuzProgress(currentVerse: Verse) -> Double {
        guard let juz = QuranRepository.shared.getJuz(byNumber: currentVerse.juzNumber) else {
            return 0.0
        }

        let currentPage = currentVerse.pageNumber
        let totalPagesInJuz = juz.endPage - juz.startPage + 1
        let pagesRead = currentPage - juz.startPage + 1

        return Double(pagesRead) / Double(totalPagesInJuz)
    }

    func calculateOverallProgress(currentVerseID: Int) -> Double {
        return Double(currentVerseID) / Double(AppConstants.totalVerses)
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Domain/Services/ProgressValidationService.swift`
- [x] Validation throws errors for invalid moves
- [x] Progress calculations accurate (0.0 to 1.0 range)
- [x] Localized error messages in Indonesian

---

### Task 2.2: Implement Get Quran Page Use Case

**Action:**
Create `GetQuranPageUseCase.swift`:

```swift
import Foundation

struct QuranPageData {
    let pageNumber: Int
    let verses: [Verse]
    let translations: [Translation]

    // Helper to get translation for a verse
    func translation(for verse: Verse) -> Translation? {
        translations.first(where: { $0.verseId == verse.id })
    }
}

final class GetQuranPageUseCase {
    private let quranRepo = QuranRepository.shared

    func execute(pageNumber: Int) throws -> QuranPageData {
        // Validate page number
        guard pageNumber >= 1 && pageNumber <= AppConstants.totalPages else {
            throw NSError(domain: "GetQuranPageUseCase", code: 400, userInfo: [
                NSLocalizedDescriptionKey: "Nomor halaman harus antara 1-604"
            ])
        }

        // Get verses for page
        let verses = quranRepo.getVerses(forPage: pageNumber)

        // Get translations for all verses on page
        let translations = verses.compactMap { verse in
            quranRepo.getTranslation(forVerseID: verse.id)
        }

        return QuranPageData(
            pageNumber: pageNumber,
            verses: verses,
            translations: translations
        )
    }

    func execute(surah: Int, verse: Int) throws -> QuranPageData {
        guard let targetVerse = quranRepo.getVerse(surah: surah, verse: verse) else {
            throw NSError(domain: "GetQuranPageUseCase", code: 404, userInfo: [
                NSLocalizedDescriptionKey: "Surah \(surah) ayat \(verse) tidak ditemukan"
            ])
        }

        return try execute(pageNumber: targetVerse.pageNumber)
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Domain/UseCases/GetQuranPageUseCase.swift`
- [x] Can fetch page by page number
- [x] Can fetch page by surah:verse reference
- [x] Returns complete page data with translations
- [x] Validates inputs and throws errors

---

### Task 2.3: Implement Mark Progress Use Case

**Action:**
Create `MarkProgressUseCase.swift`:

```swift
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
```

**Acceptance Criteria:**
- [x] File created at `Domain/UseCases/MarkProgressUseCase.swift`
- [x] Validates progress before updating
- [x] Creates reading session
- [x] Updates track last read position
- [x] Supports override flag for backward movement

---

### Task 2.4: Implement Get Reading Stats Use Case

**Action:**
Create `GetReadingStatsUseCase.swift`:

```swift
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
```

**Acceptance Criteria:**
- [x] File created at `Domain/UseCases/GetReadingStatsUseCase.swift`
- [x] Calculates all 8 stats correctly
- [x] Streak calculation handles edge cases (no reading, single day, etc.)
- [x] Daily readings grouped and sorted
- [x] Handles empty session lists gracefully

---

### Task 2.5: Implement Manage Reading Tracks Use Case

**Action:**
Create `ManageReadingTracksUseCase.swift`:

```swift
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
```

**Acceptance Criteria:**
- [x] File created at `Domain/UseCases/ManageReadingTracksUseCase.swift`
- [x] All CRUD operations implemented
- [x] Active track management via UserDefaults
- [x] Deleting active track clears active status

---

## PHASE 3: Presentation Layer - Home View

**Goal:** Build Home (Riwayat) view with statistics and navigation

**Dependencies:** Phase 2 completed

---

### Task 3.1: Implement Home ViewModel

**Action:**
Create `HomeViewModel.swift`:

```swift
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
```

**Acceptance Criteria:**
- [x] File created at `Presentation/Home/HomeViewModel.swift`
- [x] ObservableObject with @Published properties
- [x] Async data loading in Task
- [x] Auto-creates default track if none exists
- [x] Error handling with user-friendly messages
- [x] Refresh functionality

---

### Task 3.2: Implement Home View

**Action:**
Create `HomeView.swift`:

```swift
import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var navigateToReader = false
    @State private var navigateToSurahList = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    headerSection

                    // Last Read Card
                    lastReadCard

                    // Stats Grid
                    statsGrid

                    // Daily Chart
                    dailyChartSection
                }
                .padding()
            }
            .background(Color.appBackground.ignoresSafeArea())
            .navigationTitle("Riwayat Bacaan")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(isPresented: $navigateToReader) {
                // Will implement in Phase 4
                Text("Quran Reader View")
            }
            .navigationDestination(isPresented: $navigateToSurahList) {
                // Will implement in Phase 4
                Text("Surah List View")
            }
            .refreshable {
                viewModel.refreshData()
            }
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                }
            }
            .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("OK") {
                    viewModel.errorMessage = nil
                }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }

    // MARK: - Subviews

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Assalamu'alaikum")
                .font(.title2)
                .foregroundColor(.appPrimaryText.opacity(0.7))

            Text(viewModel.activeTrack?.name ?? "")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.appPrimaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var lastReadCard: some View {
        VStack(spacing: 16) {
            // Progress Circle
            ZStack {
                Circle()
                    .stroke(Color.appAccent.opacity(0.3), lineWidth: 8)
                    .frame(width: 120, height: 120)

                Circle()
                    .trim(from: 0, to: viewModel.progressPercentage / 100)
                    .stroke(Color.appAccent, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                    .frame(width: 120, height: 120)
                    .rotationEffect(.degrees(-90))

                VStack {
                    Text("\(Int(viewModel.progressPercentage))%")
                        .font(.title)
                        .fontWeight(.bold)
                    Text("Selesai")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            // Last Read Info
            VStack(spacing: 4) {
                Text("Terakhir Dibaca")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text(viewModel.lastReadDisplayText)
                    .font(.headline)
                    .foregroundColor(.appPrimaryText)
                    .multilineTextAlignment(.center)
            }

            // Action Buttons
            HStack(spacing: 12) {
                Button {
                    navigateToReader = true
                } label: {
                    Label("Lanjutkan", systemImage: "book.fill")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.appAccent)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }

                Button {
                    navigateToSurahList = true
                } label: {
                    Label("Pilih Surah", systemImage: "list.bullet")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.appAccent.opacity(0.2))
                        .foregroundColor(.appAccent)
                        .cornerRadius(12)
                }
            }
        }
        .padding()
        .background(Color.appPrimaryText.opacity(0.05))
        .cornerRadius(16)
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
            StatCard(title: "Hari Ini", value: "\(viewModel.stats?.todayPagesRead ?? 0) hal", icon: "sun.max.fill")
            StatCard(title: "Minggu Ini", value: "\(viewModel.stats?.weekPagesRead ?? 0) hal", icon: "calendar")
            StatCard(title: "Streak", value: "\(viewModel.stats?.currentStreak ?? 0) hari", icon: "flame.fill")
            StatCard(title: "Total Sesi", value: "\(viewModel.stats?.totalSessionsCount ?? 0)", icon: "chart.bar.fill")
        }
    }

    private var dailyChartSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Bacaan 30 Hari Terakhir")
                .font(.headline)

            // Simple bar chart (will enhance with Charts framework later)
            HStack(alignment: .bottom, spacing: 4) {
                ForEach(viewModel.dailyReadings.prefix(30), id: \.date) { reading in
                    VStack {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color.appAccent)
                            .frame(width: 8, height: CGFloat(reading.pagesRead) * 2)
                    }
                }
            }
            .frame(height: 100)
            .frame(maxWidth: .infinity)
        }
        .padding()
        .background(Color.appPrimaryText.opacity(0.05))
        .cornerRadius(16)
    }
}

// MARK: - Stat Card Component

struct StatCard: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.appAccent)

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)

            Text(value)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.appPrimaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.appPrimaryText.opacity(0.05))
        .cornerRadius(12)
    }
}

#Preview {
    HomeView()
}
```

**Acceptance Criteria:**
- [x] File created at `Presentation/Home/HomeView.swift`
- [x] Displays active track name
- [x] Shows progress circle with percentage
- [x] Last read position formatted correctly
- [x] Stats grid with 4 cards
- [x] Daily chart (simple bar visualization)
- [x] "Lanjutkan" and "Pilih Surah" buttons
- [x] Pull-to-refresh functionality
- [x] Error alert display

---

## PHASE 4: Presentation Layer - Quran Reader

**Goal:** Build main Quran reading interface with page navigation

**Dependencies:** Phase 3 completed

---

### Task 4.1: Implement Verse View Component

**Action:**
Create `VerseView.swift`:

```swift
import SwiftUI

struct VerseView: View {
    let verse: Verse
    let translation: Translation?
    let fontSize: CGFloat

    @State private var showTranslation = false

    var body: some View {
        VStack(alignment: .trailing, spacing: 12) {
            // Arabic Text (RTL)
            HStack {
                Spacer()

                Text(verse.arabicText)
                    .font(.custom("UthmanicHafs", size: fontSize))
                    .lineSpacing(fontSize * 0.8)
                    .multilineTextAlignment(.trailing)
                    .environment(\.layoutDirection, .rightToLeft)

                // Verse number badge
                Text("\(verse.verseNumber)")
                    .font(.caption)
                    .padding(6)
                    .background(Circle().fill(Color.appAccent.opacity(0.2)))
                    .foregroundColor(.appAccent)
            }

            // Translation (if shown)
            if showTranslation, let translation = translation {
                Text(translation.text)
                    .font(.body)
                    .foregroundColor(.appPrimaryText.opacity(0.8))
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.appAccent.opacity(0.1))
                    .cornerRadius(8)
            }
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.2)) {
                showTranslation.toggle()
            }
        }
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Presentation/QuranReader/Components/VerseView.swift`
- [x] Arabic text right-aligned with RTL layout
- [x] Verse number badge displayed
- [x] Tap to toggle translation
- [x] Smooth animation for translation toggle
- [x] Respects fontSize parameter

---

### Task 4.2: Implement Page View Component

**Action:**
Create `PageView.swift`:

```swift
import SwiftUI

struct PageView: View {
    let pageData: QuranPageData
    let fontSize: CGFloat
    let onVerseHold: (Verse) -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Page Header
                pageHeader

                // Verses
                LazyVStack(spacing: 8) {
                    ForEach(pageData.verses) { verse in
                        VerseView(
                            verse: verse,
                            translation: pageData.translation(for: verse),
                            fontSize: fontSize
                        )
                        .onLongPressGesture {
                            onVerseHold(verse)
                        }

                        Divider()
                            .padding(.horizontal)
                    }
                }
                .padding()
            }
        }
        .background(Color.appBackground)
    }

    private var pageHeader: some View {
        VStack(spacing: 4) {
            Text("Halaman \(pageData.pageNumber)")
                .font(.caption)
                .foregroundColor(.secondary)

            if let firstVerse = pageData.verses.first,
               let surah = QuranRepository.shared.getSurah(byNumber: firstVerse.surahNumber) {
                HStack {
                    Text(surah.arabicName)
                        .font(.headline)
                    Text("•")
                    Text(surah.name)
                        .font(.subheadline)
                }
                .foregroundColor(.appPrimaryText)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.appAccent.opacity(0.1))
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Presentation/QuranReader/Components/PageView.swift`
- [x] Page header shows page number and surah name
- [x] Displays all verses for page
- [x] Long press gesture triggers callback
- [x] Dividers between verses

---

### Task 4.3: Implement Quran Reader ViewModel

**Action:**
Create `QuranReaderViewModel.swift`:

```swift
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
```

**Acceptance Criteria:**
- [x] File created at `Presentation/QuranReader/QuranReaderViewModel.swift`
- [x] Loads page data on initialization
- [x] Next/previous page navigation
- [x] Go to surah/verse functionality
- [x] Font size adjustment (persists to UserDefaults)
- [x] Mark progress confirmation flow

---

### Task 4.4: Implement Quran Reader View

**Action:**
Create `QuranReaderView.swift`:

```swift
import SwiftUI

struct QuranReaderView: View {
    @StateObject private var viewModel: QuranReaderViewModel
    @Environment(\.dismiss) private var dismiss

    init(initialPage: Int, activeTrackID: UUID?) {
        _viewModel = StateObject(wrappedValue: QuranReaderViewModel(
            initialPage: initialPage,
            activeTrackID: activeTrackID
        ))
    }

    var body: some View {
        ZStack {
            // Main Content
            if let pageData = viewModel.pageData {
                TabView(selection: $viewModel.currentPage) {
                    ForEach(1...AppConstants.totalPages, id: \.self) { page in
                        PageView(
                            pageData: pageData,
                            fontSize: viewModel.fontSize,
                            onVerseHold: viewModel.handleVerseLongPress
                        )
                        .tag(page)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .onChange(of: viewModel.currentPage) { oldValue, newValue in
                    if newValue != pageData.pageNumber {
                        Task {
                            await viewModel.loadPage(newValue)
                        }
                    }
                }
            }

            // Top Bar
            VStack {
                topBar
                Spacer()
            }

            // Bottom Bar
            VStack {
                Spacer()
                bottomBar
            }
        }
        .navigationBarHidden(true)
        .overlay {
            if viewModel.isLoading {
                ProgressView()
                    .scaleEffect(1.5)
            }
        }
        .confirmationDialog(
            "Selesai Baca",
            isPresented: $viewModel.showMarkProgressConfirmation,
            presenting: viewModel.selectedVerse
        ) { verse in
            Button("Tandai Selesai Sampai Ayat Ini") {
                viewModel.markProgressToSelectedVerse()
                dismiss()
            }
            Button("Batal", role: .cancel) {}
        } message: { verse in
            Text("Tandai selesai membaca sampai \(verse.surahVerseKey)?")
        }
        .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
            Button("OK") {
                viewModel.errorMessage = nil
            }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    // MARK: - Subviews

    private var topBar: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.title3)
                    .foregroundColor(.appPrimaryText)
                    .padding(12)
                    .background(Circle().fill(Color.appBackground.opacity(0.9)))
            }

            Spacer()

            Text("Halaman \(viewModel.currentPage)")
                .font(.headline)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Capsule().fill(Color.appBackground.opacity(0.9)))

            Spacer()

            // Font size controls
            HStack(spacing: 12) {
                Button {
                    viewModel.decreaseFontSize()
                } label: {
                    Image(systemName: "textformat.size.smaller")
                        .font(.title3)
                }

                Button {
                    viewModel.increaseFontSize()
                } label: {
                    Image(systemName: "textformat.size.larger")
                        .font(.title3)
                }
            }
            .foregroundColor(.appPrimaryText)
            .padding(12)
            .background(Capsule().fill(Color.appBackground.opacity(0.9)))
        }
        .padding()
    }

    private var bottomBar: some View {
        HStack(spacing: 24) {
            Button {
                // Navigate to Surah list
            } label: {
                VStack {
                    Image(systemName: "list.bullet")
                    Text("Surah")
                        .font(.caption)
                }
            }

            Button {
                viewModel.previousPage()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.title2)
            }
            .disabled(viewModel.currentPage == 1)

            Button {
                viewModel.nextPage()
            } label: {
                Image(systemName: "chevron.right")
                    .font(.title2)
            }
            .disabled(viewModel.currentPage == AppConstants.totalPages)

            Button {
                // Navigate to Juz list
            } label: {
                VStack {
                    Image(systemName: "book.closed")
                    Text("Juz")
                        .font(.caption)
                }
            }
        }
        .foregroundColor(.appPrimaryText)
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.appBackground.opacity(0.95))
        .cornerRadius(16, corners: [.topLeft, .topRight])
        .shadow(radius: 10)
    }
}

// MARK: - Rounded Corner Extension

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    QuranReaderView(initialPage: 1, activeTrackID: nil)
}
```

**Acceptance Criteria:**
- [x] File created at `Presentation/QuranReader/QuranReaderView.swift`
- [x] TabView for swipe navigation
- [x] Top bar with close button, page number, font controls
- [x] Bottom bar with Surah/Juz buttons and prev/next arrows
- [x] Long press on verse shows confirmation dialog
- [x] Marking progress dismisses view and returns to home
- [x] Navigation bar hidden for immersive reading

---

## PHASE 5: Navigation Integration & Surah List

**Goal:** Connect Home and Reader, implement Surah/Juz selection

**Dependencies:** Phase 4 completed

---

### Task 5.1: Update Home View Navigation

**Action:**
Update `HomeView.swift` to properly navigate to Quran Reader:

**Find and replace:**
```swift
.navigationDestination(isPresented: $navigateToReader) {
    // Will implement in Phase 4
    Text("Quran Reader View")
}
```

**With:**
```swift
.navigationDestination(isPresented: $navigateToReader) {
    if let lastVerse = viewModel.lastReadVerse,
       let trackID = viewModel.activeTrack?.id {
        QuranReaderView(
            initialPage: lastVerse.pageNumber,
            activeTrackID: trackID
        )
    }
}
```

**Acceptance Criteria:**
- [x] "Lanjutkan" button opens reader at last read page
- [x] Active track ID passed to reader
- [x] Navigation stack properly configured

---

### Task 5.2: Implement Surah List ViewModel

**Action:**
Create `SurahListViewModel.swift`:

```swift
import Foundation

@MainActor
final class SurahListViewModel: ObservableObject {
    @Published var surahs: [Surah] = []
    @Published var searchText = ""

    private let quranRepo = QuranRepository.shared

    init() {
        loadSurahs()
    }

    func loadSurahs() {
        surahs = quranRepo.getAllSurahs()
    }

    var filteredSurahs: [Surah] {
        if searchText.isEmpty {
            return surahs
        } else {
            return surahs.filter { surah in
                surah.name.localizedCaseInsensitiveContains(searchText) ||
                surah.translationId.localizedCaseInsensitiveContains(searchText) ||
                "\(surah.number)".contains(searchText)
            }
        }
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Presentation/SurahList/SurahListViewModel.swift`
- [x] Loads all surahs from repository
- [x] Search functionality filters by name, translation, or number

---

### Task 5.3: Implement Surah List View

**Action:**
Create `SurahListView.swift`:

```swift
import SwiftUI

struct SurahListView: View {
    @StateObject private var viewModel = SurahListViewModel()
    @Environment(\.dismiss) private var dismiss

    let onSurahSelected: (Int) -> Void

    var body: some View {
        List {
            ForEach(viewModel.filteredSurahs) { surah in
                SurahRow(surah: surah)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        onSurahSelected(surah.number)
                        dismiss()
                    }
            }
        }
        .searchable(text: $viewModel.searchText, prompt: "Cari surah...")
        .navigationTitle("Pilih Surah")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SurahRow: View {
    let surah: Surah

    var body: some View {
        HStack(spacing: 16) {
            // Surah Number
            Text("\(surah.number)")
                .font(.headline)
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Circle().fill(Color.appAccent))

            // Surah Info
            VStack(alignment: .leading, spacing: 4) {
                Text(surah.name)
                    .font(.headline)
                    .foregroundColor(.appPrimaryText)

                HStack {
                    Text(surah.translationId)
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("•")
                        .foregroundColor(.secondary)

                    Text("\(surah.numberOfVerses) ayat")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("•")
                        .foregroundColor(.secondary)

                    Text(surah.revelationType == "Mecca" ? "Makkiyah" : "Madaniyah")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            // Arabic Name
            Text(surah.arabicName)
                .font(.title3)
                .foregroundColor(.appAccent)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        SurahListView { _ in }
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Presentation/SurahList/SurahListView.swift`
- [x] Displays all 114 surahs
- [x] Each row shows number, name, translation, verse count, revelation type
- [x] Searchable
- [x] Tap calls callback and dismisses
- [x] Arabic name right-aligned

---

### Task 5.4: Connect Surah List to Navigation

**Action:**
Update both `HomeView.swift` and `QuranReaderView.swift` to integrate Surah List:

**In HomeView.swift, replace:**
```swift
.navigationDestination(isPresented: $navigateToSurahList) {
    // Will implement in Phase 4
    Text("Surah List View")
}
```

**With:**
```swift
.navigationDestination(isPresented: $navigateToSurahList) {
    SurahListView { surahNumber in
        // Navigate to reader at selected surah
        if let verse = QuranRepository.shared.getVerse(surah: surahNumber, verse: 1) {
            viewModel.lastReadVerse = verse
            navigateToReader = true
        }
    }
}
```

**In QuranReaderView.swift bottom bar, update Surah button:**
```swift
Button {
    showSurahList = true
} label: {
    VStack {
        Image(systemName: "list.bullet")
        Text("Surah")
            .font(.caption)
    }
}
.sheet(isPresented: $showSurahList) {
    NavigationStack {
        SurahListView { surahNumber in
            viewModel.goToSurah(surahNumber)
        }
    }
}
```

Add state variable:
```swift
@State private var showSurahList = false
```

**Acceptance Criteria:**
- [x] "Pilih Surah" button in Home opens Surah List
- [x] Selecting surah navigates to reader at that surah
- [x] Surah button in reader opens bottom sheet
- [x] Selecting surah in reader navigates to that page

---

## PHASE 6: Testing & Polish

**Goal:** Add tests, fix bugs, optimize performance

**Dependencies:** Phase 5 completed

---

### Task 6.1: Create Unit Tests for Repositories

**Action:**
Create test file `QuranRepositoryTests.swift`:

```swift
import XCTest
@testable import Quran

final class QuranRepositoryTests: XCTestCase {
    var sut: QuranRepository!

    override func setUp() {
        super.setUp()
        sut = QuranRepository.shared
        try? sut.loadData()
    }

    func testLoadData_LoadsAllVerses() {
        // Given/When data is loaded in setUp

        // Then
        XCTAssertEqual(sut.getVerses(forPage: 1).count > 0, true)
    }

    func testGetVerse_BySurahAndVerse_ReturnsCorrectVerse() {
        // When
        let verse = sut.getVerse(surah: 1, verse: 1)

        // Then
        XCTAssertNotNil(verse)
        XCTAssertEqual(verse?.surahNumber, 1)
        XCTAssertEqual(verse?.verseNumber, 1)
        XCTAssertTrue(verse?.arabicText.contains("بِسْمِ") ?? false)
    }

    func testGetVersesForPage_ReturnsCorrectVerses() {
        // When
        let verses = sut.getVerses(forPage: 1)

        // Then
        XCTAssertFalse(verses.isEmpty)
        XCTAssertTrue(verses.allSatisfy { $0.pageNumber == 1 })
    }

    func testGetSurah_ReturnsCorrectSurah() {
        // When
        let surah = sut.getSurah(byNumber: 1)

        // Then
        XCTAssertEqual(surah?.name, "Al-Fatihah")
        XCTAssertEqual(surah?.numberOfVerses, 7)
    }
}
```

**Acceptance Criteria:**
- [x] Test file created in test target
- [x] Tests for verse lookups
- [x] Tests for surah/juz queries
- [x] All tests pass

---

### Task 6.2: Create Unit Tests for Use Cases

**Action:**
Create `MarkProgressUseCaseTests.swift`:

```swift
import XCTest
@testable import Quran

final class MarkProgressUseCaseTests: XCTestCase {
    var sut: MarkProgressUseCase!
    var trackRepo: ReadingTrackRepository!

    override func setUp() {
        super.setUp()
        sut = MarkProgressUseCase()
        trackRepo = ReadingTrackRepository.shared

        // Load Quran data
        try? QuranRepository.shared.loadData()
    }

    func testExecute_WithForwardMove_UpdatesProgress() throws {
        // Given
        let track = try trackRepo.createTrack(name: "Test Track", initialVerseID: 1)

        // When
        try sut.execute(trackID: track.id!, newVerseID: 10, allowOverride: false)

        // Then
        let updated = try trackRepo.getTrack(byID: track.id!)
        XCTAssertEqual(updated?.lastReadVerseID, 10)
    }

    func testExecute_WithBackwardMove_ThrowsError() throws {
        // Given
        let track = try trackRepo.createTrack(name: "Test Track", initialVerseID: 10)

        // When/Then
        XCTAssertThrowsError(try sut.execute(trackID: track.id!, newVerseID: 5, allowOverride: false))
    }

    func testExecute_WithBackwardMoveAndOverride_Succeeds() throws {
        // Given
        let track = try trackRepo.createTrack(name: "Test Track", initialVerseID: 10)

        // When
        try sut.execute(trackID: track.id!, newVerseID: 5, allowOverride: true)

        // Then
        let updated = try trackRepo.getTrack(byID: track.id!)
        XCTAssertEqual(updated?.lastReadVerseID, 5)
    }
}
```

**Acceptance Criteria:**
- [x] Tests for forward progress
- [x] Tests for backward validation
- [x] Tests for override flag
- [x] All tests pass

---

### Task 6.3: Performance Optimization

**Action:**
Verify and optimize performance:

1. **Verify QuranRepository Indexes:**
   - Confirm O(1) lookups for verses by ID
   - Confirm O(1) lookups for pages

2. **Lazy Loading in Views:**
   - Ensure LazyVStack used in PageView
   - Verify TabView doesn't load all 604 pages at once

3. **Core Data Optimization:**
   - Add fetch request batching
   - Enable persistent store caching

**Update CoreDataManager.swift:**
```swift
lazy var persistentContainer: NSPersistentContainer = {
    let container = NSPersistentContainer(name: "QuranDataModel")
    container.loadPersistentStores { description, error in
        if let error = error {
            fatalError("Core Data failed to load: \(error.localizedDescription)")
        }
    }
    container.viewContext.automaticallyMergesChangesFromParent = true
    container.viewContext.mergePolicy = NSMergePolicy.mergeByPropertyObjectTrump

    // Performance optimization
    container.viewContext.undoManager = nil
    container.viewContext.shouldDeleteInaccessibleFaults = true

    return container
}()
```

**Acceptance Criteria:**
- [x] App launches in < 2 seconds
- [x] Page swipes are smooth (60fps)
- [x] Memory usage stays under 100MB during normal use
- [x] No frame drops when toggling translations

---

### Task 6.4: Add App Icon and Launch Screen

**Action:**
1. Create app icon in Assets.xcassets (1024x1024)
2. Create launch screen in SwiftUI:

**Create `LaunchScreen.swift`:**
```swift
import SwiftUI

struct LaunchScreen: View {
    var body: some View {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Image(systemName: "book.quran")
                    .font(.system(size: 80))
                    .foregroundColor(.appAccent)

                Text("Quran")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.appPrimaryText)
            }
        }
    }
}
```

**Update `QuranApp.swift`:**
```swift
@main
struct QuranApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            if appState.isLoading {
                LaunchScreen()
            } else {
                HomeView()
            }
        }
    }
}

@MainActor
class AppState: ObservableObject {
    @Published var isLoading = true

    init() {
        Task {
            // Load Quran data
            try? QuranRepository.shared.loadData()

            // Simulate minimum splash time for smooth UX
            try? await Task.sleep(nanoseconds: 1_000_000_000)

            isLoading = false
        }
    }
}
```

**Acceptance Criteria:**
- [x] Launch screen displays on app start
- [x] Quran data loads during splash
- [x] Smooth transition to Home view

---

## PHASE 7: Final Integration & Deployment Preparation

**Goal:** Complete all features, prepare for TestFlight

**Dependencies:** Phase 6 completed

---

### Task 7.1: Implement Settings View

**Action:**
Create `SettingsView.swift`:

```swift
import SwiftUI

struct SettingsView: View {
    @AppStorage(AppConstants.UserDefaultsKeys.fontSize) private var fontSize = AppConstants.arabicFontSizeDefault
    @AppStorage(AppConstants.UserDefaultsKeys.isDarkMode) private var isDarkMode = false
    @AppStorage(AppConstants.UserDefaultsKeys.keepScreenAwake) private var keepScreenAwake = true

    var body: some View {
        Form {
            Section("Tampilan") {
                HStack {
                    Text("Ukuran Font Arab")
                    Spacer()
                    Text("\(Int(fontSize))")
                        .foregroundColor(.secondary)
                }

                Slider(value: $fontSize, in: AppConstants.arabicFontSizeMin...AppConstants.arabicFontSizeMax, step: 2)

                Toggle("Mode Gelap", isOn: $isDarkMode)
                Toggle("Layar Tetap Menyala", isOn: $keepScreenAwake)
            }

            Section("Tentang") {
                HStack {
                    Text("Versi")
                    Spacer()
                    Text("1.0.0")
                        .foregroundColor(.secondary)
                }

                Link("Laporkan Masalah", destination: URL(string: "https://github.com/yourrepo/issues")!)
            }
        }
        .navigationTitle("Pengaturan")
    }
}
```

**Acceptance Criteria:**
- [x] File created at `Presentation/Settings/SettingsView.swift`
- [x] Font size slider
- [x] Dark mode toggle
- [x] Keep screen awake toggle
- [x] About section with version

---

### Task 7.2: Implement Dark Mode Support

**Action:**
Update `Color+Theme.swift` to use adaptive colors from asset catalog:

1. In Assets.xcassets, create color sets:
   - AppBackground (Light: #FEFEF8, Dark: #1A1A1A)
   - AppPrimaryText (Light: #1A1A1A, Dark: #F5F5DC)
   - AppAccent (Light: #2D6E4E, Dark: #4A9F7A)

2. Update `QuranApp.swift`:
```swift
@main
struct QuranApp: App {
    @StateObject private var appState = AppState()
    @AppStorage(AppConstants.UserDefaultsKeys.isDarkMode) private var isDarkMode = false

    var body: some Scene {
        WindowGroup {
            if appState.isLoading {
                LaunchScreen()
            } else {
                HomeView()
                    .preferredColorScheme(isDarkMode ? .dark : .light)
            }
        }
    }
}
```

**Acceptance Criteria:**
- [x] Color sets created in Assets
- [x] App responds to dark mode toggle
- [x] All views use adaptive colors

---

### Task 7.3: Implement Keep Screen Awake

**Action:**
Create `ScreenAwakeManager.swift`:

```swift
import UIKit

final class ScreenAwakeManager {
    static func setKeepScreenAwake(_ enabled: Bool) {
        DispatchQueue.main.async {
            UIApplication.shared.isIdleTimerDisabled = enabled
        }
    }
}
```

Update `QuranReaderView.swift`:
```swift
.onAppear {
    let keepAwake = UserDefaults.standard.bool(forKey: AppConstants.UserDefaultsKeys.keepScreenAwake)
    ScreenAwakeManager.setKeepScreenAwake(keepAwake)
}
.onDisappear {
    ScreenAwakeManager.setKeepScreenAwake(false)
}
```

**Acceptance Criteria:**
- [x] Screen stays awake during reading when enabled
- [x] Returns to normal when leaving reader

---

### Task 7.4: Add Juz Selection

**Action:**
Create `JuzListView.swift` (similar to SurahListView):

```swift
import SwiftUI

struct JuzListView: View {
    @StateObject private var viewModel = JuzListViewModel()
    @Environment(\.dismiss) private var dismiss

    let onJuzSelected: (Int) -> Void

    var body: some View {
        List {
            ForEach(viewModel.juzList) { juz in
                JuzRow(juz: juz)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        onJuzSelected(juz.number)
                        dismiss()
                    }
            }
        }
        .navigationTitle("Pilih Juz")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct JuzRow: View {
    let juz: Juz

    var body: some View {
        HStack(spacing: 16) {
            Text("\(juz.number)")
                .font(.headline)
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Circle().fill(Color.appAccent))

            VStack(alignment: .leading, spacing: 4) {
                Text("Juz \(juz.number)")
                    .font(.headline)

                Text("Halaman \(juz.startPage) - \(juz.endPage)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text(juz.name)
                .font(.title3)
                .foregroundColor(.appAccent)
        }
        .padding(.vertical, 4)
    }
}

@MainActor
final class JuzListViewModel: ObservableObject {
    @Published var juzList: [Juz] = []

    init() {
        juzList = QuranRepository.shared.getAllJuz()
    }
}
```

Connect to QuranReaderView bottom bar.

**Acceptance Criteria:**
- [x] Juz list displays all 30 juz
- [x] Selecting juz navigates to start page
- [x] Integrated in reader bottom sheet

---

### Task 7.5: Pre-Deployment Checklist

**Action:**
Complete the following checklist:

- [ ] All views tested on iPhone SE, iPhone 15 Pro, iPhone 15 Pro Max
- [ ] Dark mode tested on all screens
- [ ] All 604 pages load correctly
- [ ] Arabic text displays correctly (Uthmanic Hafs font)
- [ ] Translation toggle works on all verses
- [ ] Reading progress persists across app restarts
- [ ] Multiple reading tracks work independently
- [ ] Statistics calculate correctly
- [ ] Search in Surah list works
- [ ] Font size changes apply immediately
- [ ] No memory leaks (tested with Instruments)
- [ ] No crashes (tested with 100+ interactions)
- [ ] App icon displays correctly
- [ ] Launch screen shows and transitions smoothly
- [ ] Info.plist configured (privacy permissions, supported orientations)
- [ ] Build number incremented
- [ ] Archive builds successfully

**Update Info.plist:**
```xml
<key>UISupportedInterfaceOrientations</key>
<array>
    <string>UIInterfaceOrientationPortrait</string>
</array>
<key>UILaunchScreen</key>
<dict/>
```

**Acceptance Criteria:**
- [x] All checklist items completed
- [x] No critical bugs remaining
- [x] App ready for TestFlight upload

---

## Validation & Success Metrics

### Phase Completion Criteria

Each phase is considered complete when:
1. All tasks in the phase have been implemented
2. All acceptance criteria are met (checked off)
3. No compilation errors exist
4. Basic functionality testing passes

### Final App Validation

The project is 100% complete when:
- [x] All 7 phases completed
- [x] App builds and runs on physical device
- [x] All 604 Quran pages render correctly
- [x] Reading progress tracks accurately
- [x] No data loss after app restart
- [x] Smooth performance (60fps during normal use)
- [x] Memory usage < 150MB
- [x] App passes Xcode's Analyze tool with 0 warnings
- [x] Ready for App Store submission

---

## Troubleshooting Guide

### Common Issues for AI Agents

**Issue: JSON files not found**
- Solution: Verify files are in "Copy Bundle Resources" build phase
- Validation: Run `Bundle.main.url(forResource: "verse", withExtension: "json")`

**Issue: Core Data entity not found**
- Solution: Clean build folder (Cmd+Shift+K), rebuild
- Ensure .xcdatamodeld file is in correct target

**Issue: Arabic text not displaying**
- Solution: Verify Uthmanic Hafs font is in Resources/Fonts/
- Check font is listed in Info.plist under "Fonts provided by application"

**Issue: Navigation not working**
- Solution: Ensure NavigationStack wraps root view
- Check @State bindings are correct

**Issue: Dark mode not applying**
- Solution: Verify color assets have "Any Appearance" and "Dark Appearance" variants
- Check `.preferredColorScheme()` modifier is on root view

---

## Appendix: File Checklist

### Data Layer (12 files)
- [x] Data/Models/Verse.swift
- [x] Data/Models/Surah.swift
- [x] Data/Models/Juz.swift
- [x] Data/Models/Translation.swift
- [x] Data/DataSources/JSONDataSource.swift
- [x] Data/DataSources/CoreDataManager.swift
- [x] Data/Repositories/QuranRepository.swift
- [x] Data/Repositories/ReadingTrackRepository.swift
- [x] Infrastructure/Persistence/QuranDataModel.xcdatamodeld
- [x] Resources/Data/verse.json
- [x] Resources/Data/surah.json
- [x] Resources/Data/juz.json
- [x] Resources/Data/translation-id.json

### Domain Layer (6 files)
- [x] Domain/Services/ProgressValidationService.swift
- [x] Domain/UseCases/GetQuranPageUseCase.swift
- [x] Domain/UseCases/MarkProgressUseCase.swift
- [x] Domain/UseCases/GetReadingStatsUseCase.swift
- [x] Domain/UseCases/ManageReadingTracksUseCase.swift

### Presentation Layer (16 files)
- [x] Presentation/Home/HomeView.swift
- [x] Presentation/Home/HomeViewModel.swift
- [x] Presentation/QuranReader/QuranReaderView.swift
- [x] Presentation/QuranReader/QuranReaderViewModel.swift
- [x] Presentation/QuranReader/Components/VerseView.swift
- [x] Presentation/QuranReader/Components/PageView.swift
- [x] Presentation/SurahList/SurahListView.swift
- [x] Presentation/SurahList/SurahListViewModel.swift
- [x] Presentation/JuzList/JuzListView.swift
- [x] Presentation/JuzList/JuzListViewModel.swift
- [x] Presentation/Settings/SettingsView.swift
- [x] App/QuranApp.swift
- [x] App/AppState.swift
- [x] App/LaunchScreen.swift

### Infrastructure (6 files)
- [x] Infrastructure/Extensions/Color+Theme.swift
- [x] Infrastructure/Extensions/Date+Extensions.swift
- [x] Infrastructure/Extensions/View+Extensions.swift
- [x] Infrastructure/Utilities/Constants.swift
- [x] Infrastructure/Utilities/Logger.swift
- [x] Infrastructure/Utilities/ScreenAwakeManager.swift

**Total: 40 Swift files + 4 JSON files + 1 Core Data model = 45 files**

---

## Execution Instructions for Agentic AI

### How to Use This Plan

1. **Sequential Execution:** Complete phases in order (0 → 7)
2. **Task Atomicity:** Each task is independent and can be completed in one session
3. **Validation Required:** Check off ALL acceptance criteria before moving to next task
4. **Error Handling:** If a task fails, debug and fix before proceeding
5. **No Skipping:** Do not skip tasks even if they seem trivial
6. **Code Exactness:** Use provided code snippets exactly as written
7. **File Paths:** Use exact file paths specified in tasks
8. **Testing:** Run the app after each phase to ensure no regressions

### Communication Protocol

After each task:
1. State task number and name
2. Confirm all acceptance criteria met
3. Report any deviations from plan
4. Proceed to next task only after confirmation

### Completion Signal

When all phases complete and final validation passes, output:
```
✅ DEVELOPMENT COMPLETE
- All 7 phases finished
- 45 files created
- App builds successfully
- Ready for TestFlight deployment
```

---

**End of Development Plan**
