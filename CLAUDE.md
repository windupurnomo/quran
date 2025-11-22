# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is an iOS mobile application for reading the Quran, built with Swift and SwiftUI. The app is currently in the planning/design phase with no implementation yet.

**Platform**: iOS 16.0+
**Language**: Swift 5.9+
**UI Framework**: SwiftUI
**Architecture**: MVVM (Model-View-ViewModel) with Repository Pattern

## Core Features

The application consists of two main modules:

1. **Baca Quran Module**: Page-based Quran reading (604 pages following Mushaf Madinah layout)
   - Arabic text with Indonesian translation
   - Navigation by Surah, Ayat, Juz, or page number
   - Reading progress tracking with "Selesai Baca" marking system
   - Customizable font size and light/dark themes

2. **Riwayat (History) Module**: Reading progress tracking and analytics
   - Multiple independent "Reading Tracks" for different goals (e.g., Khatam Ramadan, Muroja'ah)
   - Daily, weekly, and monthly reading statistics with graphs
   - Session history with timestamps and page counts
   - Last read position tracking per track

## Data Structure

### Static Data (Bundled JSON Files)

Located in `data/` directory:

- **verse.json**: Complete Quran verses with structure:
  ```json
  {
    "id": number,
    "surahNumber": number,
    "verseNumber": number,
    "arabicText": string,
    "juzNumber": number,
    "pageNumber": number (1-604)
  }
  ```

- **surah.json**: 114 Surah metadata:
  ```json
  {
    "number": number,
    "name": string (Latin),
    "arabicName": string,
    "translationId": string (Indonesian),
    "numberOfVerses": number,
    "startPage": number,
    "endPage": number,
    "revelationType": "Mecca" | "Medina"
  }
  ```

- **juz.json**: 30 Juz metadata:
  ```json
  {
    "number": number,
    "name": string (Arabic),
    "startPage": number,
    "endPage": number,
    "startSurah": number,
    "startVerse": number,
    "endSurah": number,
    "endVerse": number
  }
  ```

- **translation-id.json**: Indonesian translation metadata:
  ```json
  {
    "verseId": number,
    "text": string,
  }
  ```

**Data Models for Static Data**

```swift
// Static Data Models (Loaded from bundled JSON/DB)
struct Verse {
  let id: Int
  let surah: Surah
  let juz: Juz
  let verseNumber: Int
  let pageNumber: Int
  let arabicText: String
}

struct Surah {
    let number: Int
    let name: String        // latin
    let arabicName: String  // Arabic
    let translationId: String // Indonesian
    let numberOfVerses: Int
    let startPage: Int
    let endPage: Int
    let revelationType: String // Makkiyyah/Madaniyyah
}

struct Juz {
    let number: Int
    let name: String      // Arabic
    let startPage: Int
    let endPage: Int
}

struct Translation {
    let verse: Verse
    let text: String        // Indonesian
}

```

### Dynamic User Data (To be implemented with Core Data/SwiftData)

**ReadingTrack**: User's reading workspaces
- Unique ID, name, optional description
- Last read position (Surah:Verse)
- Creation and last read timestamps
- Relationship to ReadingSessions

**ReadingSession**: Individual reading sessions
- Timestamp, start/end positions (Verse references)
- Pages read count
- Foreign key to ReadingTrack

**Data Models for Dynamic User Data**

```swift
struct ReadingTrack {
    let id: UUID
    var name: String
    var description: String?
    let createdAt: Date
    var lastReadAt: Date
    var lastReadPosition: Verse
    var sessions: [ReadingSession]
}

struct ReadingSession {
    let id: UUID
    let track: ReadingTrack
    let timestamp: Date
    let startPosition: Verse
    let endPosition: Verse
    let pagesRead: Int
}

// Computed Statistics
struct DailyStats {
    let date: Date
    let trackId: UUID
    let totalPages: Int
    let sessionCount: Int
}
```

## Navigation Structure

The app uses a single navigation stack without a tab bar:

```
Home (Riwayat) [Root/Landing Page]
  ├── Current active reading track display
  ├── Last read position (prominent)
  ├── "Lanjutkan Membaca" primary CTA
  ├── Quick navigation shortcuts (Go to Surah/Juz)
  ├── Today's reading statistics
  └── Reading history graphs (daily/weekly/monthly)

  → [Push Navigation] → Baca Quran (Reading View)
      ├── Arabic text with page layout matching Mushaf Madinah
      ├── Swipe left/right for page navigation
      ├── Tap verse to show/hide translation
      ├── Tap & hold verse → "Selesai Baca" to mark progress
      ├── Bottom bar: Navigation to Surah/Ayat/Juz
      └── Back button returns to Home
```

**Key Flow**: After marking "Selesai Baca", the app auto-navigates back to Home (Riwayat) showing updated progress, creating a closed feedback loop.

## Design Philosophy

- **Clean & Minimal**: Following Apple Human Interface Guidelines
- **Typography First**: Focus on Arabic text readability (Uthmanic Hafs font)
- **Progressive Disclosure**: Advanced features hidden until needed
- **Gesture-based**: Swipe navigation, tap interactions, minimal buttons
- **Offline First**: All data bundled, no internet required after installation
- **Reading Focus**: Maximize content area, minimize UI chrome

## Key Technical Decisions

1. **Page-based Navigation**: 604 pages matching physical Mushaf Madinah layout
2. **Strict Sequential Tracking**: Users can only mark progress forward from their last position (with override warning)
3. **Multiple Reading Tracks**: Independent workspaces allowing parallel reading goals
4. **Single Navigation Stack**: No tab bar to maximize reading area; Home is the primary landing page
5. **Auto-return After Marking**: "Selesai Baca" automatically returns user to Home to see updated stats

## Color Palette

**Light Mode:**
- Background: #FEFEF8 (warm off-white)
- Primary Text: #1A1A1A
- Accent: #2D6E4E (calm green)

**Dark Mode:**
- Background: #1A1A1A
- Primary Text: #F5F5DC (beige/cream)
- Accent: #4A9F7A (lighter green)

## Typography

- **Arabic Text**: Uthmanic Hafs font, 24pt default (18-32pt range), line height 1.8
- **Headings**: SF Pro Display, 28pt/22pt/18pt, Semibold/Bold
- **Body**: SF Pro Text, 16pt, Regular, line height 1.5

## Important Algorithms

### Page-to-Verse Mapping
Query verses where `pageNumber` matches the requested page.

### Verse-to-Page Mapping
Look up `pageNumber` from verses table using `surahNumber` and `verseNumber`.

### Progress Calculation
- **Surah Progress**: (current verse / total verses in surah) × 100
- **Juz Progress**: ((current page - juz start page) / (juz end page - juz start page)) × 100

### Session Validation
Convert verse positions to absolute verse IDs, ensure new position ≥ last position before allowing "Selesai Baca".

## Development Context

This repository is currently in **planning phase**. The `PRD.md` contains comprehensive product requirements (1337 lines), and `user-stories.md` defines 13 user stories across 3 epics.

No Swift code has been written yet. The data files are prepared and ready for integration.

## When Implementing

- Load static JSON data at app launch or use bundled SQLite database
- Implement Core Data/SwiftData models for ReadingTrack and ReadingSession
- Use SwiftUI Charts for graph visualization
- Handle RTL (right-to-left) layout for Arabic text
- Implement UserDefaults for app settings (theme, font size, keep screen awake)
- Consider using `NavigationStack` (iOS 16+) for modern navigation
- Use Combine for reactive data flow between ViewModels and Views

## References

- Full PRD: `PRD.md` (1337 lines with detailed specifications)
- User Stories: `user-stories.md` (13 stories)
- Quran Data: `data/quran.json` (6236 verses)
- Surah Metadata: `data/surah.json` (114 surahs)
- Juz Metadata: `data/juz.json` (30 juz)
