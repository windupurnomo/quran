# Product Requirements Document (PRD)
# Aplikasi Mobile Quran Reader

**Version:** 1.1
**Last Updated:** November 21, 2025
**Platform:** iOS (Swift/SwiftUI)
**Document Owner:** Product Team

---

## 1. Executive Summary

### 1.1 Product Vision
Aplikasi mobile Quran reader berbasis iOS yang mengutamakan clean, profesional mengikuti design Apple Human Interface Guidelines yang fokus pada pengalaman membaca Al-Quran yang nyaman, dengan sistem tracking riwayat baca yang membantu user memantau progress tilawah mereka.

### 1.2 Value Proposition
- **Simplicity First**: Desain minimalis yang menghilangkan distraksi, fokus pada teks Al-Quran
- **Progress Tracking**: Sistem reading track yang fleksibel untuk multiple tujuan bacaan (khatam, muroja'ah, dll)
- **Fully Offline**: Tidak memerlukan koneksi internet setelah instalasi
- **Personalized Reading Experience**: Customization yang cukup tanpa overwhelm user

### 1.3 Core Features
1. **Modul Baca Quran**: Layout per halaman (1-604) berdasarkan Mushaf Madinah dengan terjemahan Indonesia
2. **Modul Riwayat Baca**: Multiple named reading tracks dengan analytics dan grafik progress

---

## 2. Product Overview

### 2.1 Target Users

**Primary Users:**
- Muslim yang ingin membaca Al-Quran secara rutin
- User yang ingin tracking progress khatam Al-Quran
- User yang memiliki multiple reading goals (misal: khatam rutin + muroja'ah hafalan)

**User Characteristics:**
- Familiar dengan smartphone iOS
- Memiliki kebiasaan atau ingin membangun kebiasaan membaca Al-Quran
- Menghargai simplicity dan clean design
- Menggunakan aplikasi primarily offline

### 2.2 User Needs
- Membaca Al-Quran dengan layout yang sama dengan mushaf fisik
- Memahami ayat melalui terjemahan Indonesia
- Tracking progress bacaan untuk motivasi dan konsistensi
- Fleksibilitas untuk mengelola multiple reading goals
- Akses cepat ke surat, ayat, atau juz tertentu

### 2.3 Design Philosophy

**Clean Design Principles:**
1. **Minimal UI Elements**: Hanya tampilkan yang essential, hide yang jarang digunakan
2. **Typography First**: Focus pada readability teks Arab dan terjemahan
3. **Whitespace**: Berikan ruang bernafas untuk teks Al-Quran
4. **Gesture-based Navigation**: Swipe untuk navigasi natural, kurangi button clutter
5. **Progressive Disclosure**: Fitur advanced tersembunyi, muncul saat dibutuhkan

---

## 3. Feature Requirements

## 3.1 Modul 1: Baca Quran

### 3.1.1 Overview
Modul utama untuk membaca Al-Quran dengan layout per halaman (1-604) mengikuti Mushaf Madinah. User dapat navigasi antar halaman, melihat terjemahan, dan menandai progress bacaan.

### 3.1.2 Core Components

#### A. Area Utama - Teks Al-Quran
**Requirements:**
- Display teks Arab Al-Quran sesuai layout Mushaf Madinah
- Mempertahankan visual layout dan line breaks yang sama dengan mushaf fisik
- Font Arab yang jelas dan mudah dibaca (LPMQ / Uthmanic script)
- Responsive terhadap font size setting user
- Prioritas whitespace dan breathing room

**Specifications:**
- Font default: Hafs Uthmanic font atau equivalent
- Line height: 1.5x minimum untuk readability
- Padding: Sufficient margin dari edge layar
- Color: Adjustable berdasarkan theme (dark/light)

#### B. Metadata Display

**1. Nomor Halaman**
- Position: Top atau bottom center (atau corner)
- Format: "Halaman X"
- Always visible
- Font: System font, subtle color (tidak mengganggu)

**2. Nama Surat**
- Position: Top bar atau header area
- Display: Nama Arab + transliterasi Latin
- Example: "البقرة • Al-Baqarah"
- Sticky header behavior (optional: auto-hide on scroll)

**3. Nomor Surat**
- Display together with nama surat
- Format: "#2"

**4. Nomor Juz**
- Position: corner
- Format: "Juz 1"

#### C. Progress Indicators

**1. Progress Surat**
- Visual: Progress bar
- Calculation: (Current ayat in surat / Total ayat in surat) × 100%
- Update: Real-time based on visible ayat di halaman
- Display: Subtle, tidak mengganggu reading experience
- Format: Horizontal progress bar di bawah nama surat

**2. Progress Juz**
- Visual: Progress bar
- Calculation: (Current page in juz / Total pages in juz) × 100%
- Format: Horizontal progress bar di bawah nomor juz


#### D. Penanda Visual

**1. Penanda Awal Surat**
- Trigger: Jika halaman mengandung ayat 1 dari suatu surat
- Visual design:
  - Basmala ornament (بسم الله الرحمن الرحيم)
  - Nama surat dalam ornamental header
  - Metadata surat: Makkiyyah/Madaniyyah, jumlah ayat
- Styling: Follows clean design - elegant tapi tidak berlebihan

**2. Penanda Awal Juz**
- Trigger: Jika halaman mengandung ayat pertama dari juz
- Visual: Badge atau marker "Juz X" di margin
- Styling: Subtle ornament atau simple badge

#### E. Navigasi

**1. Navigation Bar (Top)**

**Components:**
- **Back Button** (top-left):
  - iOS standard back button: "< Riwayat"
  - Always visible
  - Action: Dismiss/pop back to Home (Riwayat)
  - Purpose: Exit reading without marking (browse mode)

- **Settings Icon** (top-right, optional):
  - SF Symbol: gear icon
  - Opens Settings screen
  - Alternative: Settings only accessible from Home

**Behavior:**
- Standard iOS navigation bar
- Can be hidden on tap for full-screen reading
- Swipe from left edge also triggers back gesture

**2. Swipe Navigation (Page-to-Page)**
- Swipe Right → Previous page
- Swipe Left → Next page
- Smooth page transition animation
- Edge-to-edge gesture area (except left edge for back gesture)
- Visual feedback: slide animation
- Primary method for page navigation

**3. Bottom Navigation Bar**

**Purpose**: In-page navigation tools for jumping to specific locations

**Components:**
- **Go to Surat**
  - Opens modal/sheet dengan list semua surat
  - Display: Nomor, nama Arab, nama Latin, jumlah ayat
  - Search functionality
  - Tap surat → Navigate ke halaman awal surat (halaman dengan ayat 1)

- **Go to Surat & Ayat**
  - Opens modal dengan 2-step picker:
    - Step 1: Pilih surat (dari dropdown/list)
    - Step 2: Pilih ayat (based on selected surat)
  - Navigate ke halaman yang mengandung ayat tersebut

- **Go to Juz**
  - Opens modal/sheet dengan list juz 1-30
  - Display: "Juz X • Mulai dari [Surat:Ayat]"
  - Tap juz → Navigate ke halaman awal juz

- **Previous Page**
  - Icon/button untuk prev page
  - Disabled jika di halaman 1
  - Alternative to swipe gesture

- **Next Page**
  - Icon/button untuk next page
  - Disabled jika di halaman 604
  - Alternative to swipe gesture

**Bottom Bar Behavior:**
- Auto-hide: Hide saat reading (tap empty area untuk toggle)
- Compact design: Icon-based dengan minimal text
- Translucent background untuk tidak menutupi teks
- Positioned at bottom, above safe area

**4. Quick Jump**
- Long-press page number → Open direct input
- User ketik nomor halaman → Navigate
- Validation: Must be between 1-604

---

**Navigation Summary:**
- **To Home**: Back button or swipe from left edge (anytime, without saving)
- **To Home (with save)**: "Selesai Baca" → auto-dismiss to Home
- **Between Pages**: Swipe left/right or bottom bar prev/next buttons
- **To Specific Location**: Bottom bar "Go to" buttons

#### F. Terjemahan Indonesia

**Behavior:**
- **Default**: Terjemahan hidden
- **Activation**: Tap pada ayat untuk toggle terjemahan ayat tersebut
- **Display**:
  - Terjemahan muncul di bawah ayat yang di-tap
  - Background: Subtle highlight atau card
  - Font: System font (SF Pro), ukuran lebih kecil dari Arab
  - Color: Secondary text color
- **Deactivation**: Tap ayat lagi atau tap area lain untuk hide
- **Multiple Ayat**: User bisa expand multiple ayat sekaligus
- **Persistence**: State tidak persist (setiap buka halaman, semua collapsed)

**Optional Enhancement:**
- Toggle button untuk "Show all translations on page"

#### G. Fitur "Selesai Baca"

**Purpose**: Manual marking untuk mengakhiri reading session dan update progress

**UI Implementation:**
- **Trigger**: Tap ayat terakhir yang dibaca
- **Button/Indicator**:
  - Appears: Saat user tap & hold ayat
  - Position: Contextual menu atau bottom sheet
  - Label: "Selesai Baca"

**Validation Logic (Strict Sequential):**
```
IF selected_ayat_position >= last_read_position:
    ✓ Allow marking
    → Update last position
    → Record session (start to end range)
    → Update statistics
ELSE:
    ✗ Show warning
    → "Ayat ini sebelum posisi terakhir Anda ([Last Surat]:[Last Ayat])"
    → Options: "Lanjutkan Tandai" atau "Batal"
```

**Confirmation Flow:**
1. User tap & hold ayat terakhir yang dibaca
2. Contextual menu muncul
3. User tap "Selesai Baca"
4. Confirmation dialog:
   - "Tandai selesai baca di [Surat Name] ayat [X]?"
   - Progress dalam sesi ini: X halaman
   - "Ya, Selesai" | "Batal"
5. System updates:
   - Last read position → current ayat
   - Create session record (timestamp, start position, end position, page count)
   - Update statistics (total pages read today, etc.)
6. **Auto-navigate back to Home (Riwayat)**
   - Dismiss Baca Quran view
   - Return to Home screen
   - Home automatically refreshes with updated data

**Visual Feedback:**
- Success toast saat konfirmasi: "Progress disimpan • X halaman"
- Smooth dismiss animation back to Home
- Home displays updated:
  - Last read position (baru)
  - Today's pages count (bertambah)
  - Graphs (updated dengan session baru)

**Rationale for Auto-Navigate:**
- Creates closed loop: Read → Mark Done → See Updated Progress
- Encourages user to check their progress after session
- Natural end to reading session
- Reinforces gamification and tracking aspect

---

### 3.1.3 Customization Settings

#### Theme (Light/Dark Mode)
- **Default**: System preference
- **Options**:
  - Light mode: Cream/off-white background, dark text
  - Dark mode: Dark gray/black background, cream text
  - Auto: Follow iOS system setting
- **Scope**: App-wide setting

#### Font Size Adjustment
- **Target**: Arab text dan terjemahan
- **Control**: +/- buttons
- **Range**:
  - Arab: 18pt - 32pt (default: 24pt)
  - Terjemahan: 14pt - 22pt (default: 16pt)
- **Preview**: Live preview saat adjust
- **Persistence**: Save per user

#### Keep Screen Awake
- **Purpose**: Prevent screen dimming during reading
- **Control**: Toggle switch in settings
- **Default**: ON (for reading convenience)
- **Behavior**: Only active when in reading mode

---

### 3.1.4 User Flows - Modul Baca Quran

#### Flow 1: Mulai Membaca (First Time User)
```
1. User opens app (first time, after onboarding)
2. Lands on Home (Riwayat)
3. Default reading track: "Bacaan Saya"
4. Last position displayed: "Al-Fatihah:1"
5. User taps "Lanjutkan Membaca"
6. → Push to Baca Quran, navigate to Halaman 1
7. User reads, swipes through pages (1 → 2 → 3)
8. User reaches end of first session (halaman 3)
9. User tap & hold ayat terakhir yang dibaca
10. Tap "Selesai Baca" in contextual menu
11. Confirmation dialog: "Tandai selesai baca di Al-Baqarah:5?"
12. User confirms → System saves progress
13. → Auto-dismiss back to Home (Riwayat)
14. Home displays updated:
    - Last position: "Al-Baqarah:5"
    - Today's pages: "3 halaman"
    - Graph updated
```

#### Flow 2: Lanjut Membaca (Returning User)
```
1. User opens app (returning)
2. Lands on Home (Riwayat)
3. Active reading track: "Bacaan Saya"
4. Last position displayed: "Al-Baqarah:45" (Halaman 8)
5. User taps "Lanjutkan Membaca"
6. → Push to Baca Quran
7. → Navigate to Halaman 8 (containing Al-Baqarah:45)
8. Visual indicator: Subtle highlight on Al-Baqarah:45 (last read)
9. User continues reading, swipes to pages 9, 10, 11
10. Reaches end of session at page 11, ayat X
11. Tap & hold → "Selesai Baca" → Confirmation → Save
12. → Auto-dismiss back to Home
13. Home shows:
    - Last position updated to ayat X
    - Today's pages: "+4 halaman" (pages 8-11)
```

#### Flow 3: Navigasi ke Surat Tertentu dari Home
```
1. User on Home (Riwayat)
2. Taps "Pilih Surat" button (Quick Navigation)
3. Modal opens dengan list surat
4. User scrolls / searches "Yasin"
5. Taps "Yasin" (#36)
6. → Auto-push to Baca Quran
7. → Navigate to Halaman 440 (awal Surat Yasin)
8. Penanda awal surat visible
9. User reads
10. Options:
    a. Mark "Selesai Baca" → auto back to Home
    b. Back button "< Riwayat" → return without saving
```

#### Flow 4: Navigasi dari Dalam Reading View
```
1. User already in Baca Quran view
2. Taps bottom bar "Go to Juz"
3. Modal opens dengan list juz
4. User selects "Juz 15"
5. → Navigate to Halaman 262 (awal Juz 15)
6. Modal dismisses, user reads
7. Continue reading or go back
```

#### Flow 5: Browse Mode (Tanpa Marking)
```
1. User on Home
2. Taps "Lanjutkan Membaca" or "Pilih Surat"
3. → In Baca Quran view
4. User reads, swipes, explores different pages
5. User ingin kembali tanpa marking progress
6. Taps back button "< Riwayat"
7. → Dismiss back to Home
8. No session saved (casual browsing)
9. Last position unchanged
```

#### Flow 6: Baca Terjemahan Ayat
```
1. User reading specific halaman in Baca view
2. Wants translation of specific ayat
3. Taps on ayat
4. Terjemahan expands di bawah ayat
5. Reads translation
6. Taps ayat lagi or elsewhere
7. Translation collapses
8. Continues reading
```

---

## 3.2 Modul 2: Riwayat Baca

### 3.2.1 Overview
Modul untuk tracking dan analytics progress membaca Al-Quran. Menggunakan konsep **Reading Track** (workspace) yang memungkinkan user mengelola multiple reading goals dengan histories yang terpisah.

### 3.2.2 Konsep Reading Track

**Definition:**
Reading Track adalah workspace independen yang menyimpan:
- Last read position (surat, ayat, halaman)
- Reading history (all sessions)
- Statistics dan analytics

**Purpose:**
Memungkinkan user untuk:
- Melakukan khatam Al-Quran dengan timeline tertentu
- Muroja'ah (review) hafalan
- Bacaan rutin harian
- Multiple goals dengan progress tracking terpisah

**Characteristics:**
- **Named**: User-defined name (misal: "Khatam Ramadan", "Muroja'ah Juz 30")
- **Optional Description**: Purpose atau target (misal: "Target 30 hari", "Review hafalan")
- **Independent**: Setiap track punya last position dan history sendiri
- **Switchable**: User bisa switch antar track kapan saja
- **One Active**: Hanya satu track yang aktif pada satu waktu

**Default:**
- First install → Auto-create 1 default track bernama "Bacaan Saya"
- Starting position: Al-Fatihah:1

### 3.2.3 Core Components

**Note**: Riwayat adalah **Home Page** (landing page) dari aplikasi. Ini adalah screen pertama yang dilihat user setelah launch app.

#### A. Navigation Bar

**Position**: Top of screen

**Components:**
- **Title**: Active track name (misal: "Bacaan Saya")
  - Center or left aligned
  - Tappable → Opens track switcher dropdown
- **Settings Icon**: Top-right corner
  - SF Symbol: gear icon
  - Taps → Opens Settings screen

#### B. Current Reading Track Display (Hero Section)

**Location**: Top prominent section of Home screen

**Priority**: **Highest** - This is the primary focus of the Home page

**Information Displayed:**

**1. Last Read Position** (Most Prominent)
- **Format**: "[Nama Surat]:[Nomor Ayat]"
- **Example**: "Al-Baqarah:45"
- **Label**: "Terakhir dibaca" or "Lanjutkan dari"
- **Timestamp**: "3 jam yang lalu" atau "Kemarin, 19:30" (secondary text, smaller)
- **Typography**: Large, bold, primary color
- **Visual Emphasis**: This should be the largest text in the hero section

**2. Track Name & Description**
- **Track Name**: Smaller than position, but still prominent
- **Description**: If exists, smaller text below name (tertiary)
- **Edit Icon**: Small icon untuk edit track (subtle, not primary action)

**3. Overall Progress** (Optional, can be minimized)
- **Format**: "X/604 halaman (Y%)"
- **Visual**: Small progress indicator or text
- **Purpose**: Context for long-term progress

**Primary Action:**
- **"Lanjutkan Membaca" Button**:
  - Large, prominent CTA button
  - Accent color (primary action color)
  - Full-width or near-full-width
  - Min height: 48pt
  - Action: Navigate (push) to Baca Quran from last position

**Visual Design:**
- Hero card atau prominent section
- Subtle background color or card shadow
- Generous padding
- Focus on readability and CTA visibility

#### C. Track Quick Switcher

**Location**: Within current track section or just below it

**UI Implementation:**
- **Option 1**: Dropdown/Picker (iOS native)
  - Tap navigation title or track name → Opens picker
  - Shows all tracks with last positions
  - Select → Switch active track → UI updates

- **Option 2**: Compact button with chevron
  - Button shows current track name
  - Tap → Opens bottom sheet with all tracks
  - Each track shows: name, last position, last read time
  - Select → Confirms → Switch

**Behavior:**
- Switching track updates:
  - Last read position display
  - Today's stats (for selected track)
  - Graphs (data from selected track)
  - "Lanjutkan Membaca" button destination

**Visual:**
- Subtle, not competing with primary CTA
- Clear indication it's interactive (chevron, button style)

#### D. Quick Navigation Shortcuts

**Location**: Below current track section, above stats

**Purpose**: Allow direct navigation to specific surat/juz without entering reading view first

**Components:**

**1. "Go to Surat" Button/Card**
- Icon: Book or list icon
- Label: "Pilih Surat" or "Buka Surat"
- Action:
  - Opens Daftar Surat modal
  - User selects surat
  - **Immediately navigates to Baca Quran at that surat's first page**

**2. "Go to Juz" Button/Card**
- Icon: Bookmark or juz icon
- Label: "Pilih Juz" or "Buka Juz"
- Action:
  - Opens Daftar Juz modal
  - User selects juz
  - **Immediately navigates to Baca Quran at that juz's first page**

**Layout:**
- Horizontal row with 2 cards/buttons
- Equal width, side by side
- Compact, secondary visual hierarchy (not as prominent as "Lanjutkan Membaca")
- Optional: Add "Go to Ayat" as third option

**Visual Design:**
- Outlined buttons or subtle cards
- Icon + text
- Secondary color scheme
- Not competing with primary CTA

#### E. Jumlah yang Dibaca Hari Ini

**Metric**: Total halaman yang dibaca pada hari ini (today, 00:00 - 23:59)

**Display:**
- **Primary Number**: Large text, emphasize the number
  - Format: "12 halaman"
  - If 0: "Belum ada bacaan hari ini"
- **Context**: Small comparison text
  - Example: "↑ 3 dari kemarin" atau "Rata-rata minggu ini: 8 hal/hari"
- **Visual**:
  - Icon atau illustration
  - Color coding (neutral jika 0, positive jika ada progress)

**Position**:
- Below quick navigation shortcuts
- Above graphs
- In a quick stats section

#### F. Grafik Riwayat Baca

Visualisasi reading history untuk membantu user melihat konsistensi dan pola bacaan.

**Graph Type**: Bar chart atau line chart (based on design preference)

**Three Views:**

**1. Harian (30 Hari Terakhir)**
- X-axis: Date (misal: "Nov 1", "Nov 2", ..., "Nov 30")
- Y-axis: Jumlah halaman
- Data: Halaman dibaca per hari untuk 30 hari terakhir
- Interaction: Tap bar untuk detail hari tersebut
- Empty state: "Belum ada data bacaan"

**2. Mingguan (Minggu Ini)**
- X-axis: Day of week (Sen, Sel, Rab, Kam, Jum, Sab, Ahad)
- Y-axis: Jumlah halaman
- Data: Halaman dibaca per hari untuk minggu berjalan (Senin - Minggu)
- Highlight: Current day
- Summary: Total halaman minggu ini

**3. Bulanan (Bulan Ini)**
- X-axis: Weeks in month (Minggu 1, 2, 3, 4)
- Y-axis: Jumlah halaman
- Data: Aggregate halaman per minggu dalam bulan berjalan
- Summary: Total halaman bulan ini

**Graph Controls:**
- Tab selector: [Harian] [Mingguan] [Bulanan]
- Smooth animation saat switch view
- Color: Follow theme (light/dark mode compatible)

**Additional Info (Optional):**
- Average: Rata-rata halaman per hari/minggu
- Streak: "Konsisten X hari berturut-turut"
- Best day: Hari dengan bacaan terbanyak

---

### 3.2.4 Reading Track Management

#### A. Creating New Reading Track

**Trigger**:
- Button "Buat Reading Track Baru" di Riwayat screen
- Icon "+" di track selector

**Flow:**
```
1. User taps "Buat Reading Track"
2. Modal/sheet opens
3. Input fields:
   - Name* (required): Text input
   - Description (optional): Textarea
   - Starting Position (optional):
     - Default: Al-Fatihah:1
     - Or: Pilih surat & ayat
4. User fills form
5. Taps "Buat"
6. Validation:
   - Name tidak boleh kosong
   - Name unique (tidak sama dengan track lain)
7. Success:
   - Track created
   - Switch to new track (optional: confirm switch)
   - Toast: "Reading track '[Name]' berhasil dibuat"
```

**Validation Rules:**
- Name: 1-50 characters, tidak boleh kosong
- Description: 0-200 characters (optional)
- Starting position: Valid surat & ayat

#### B. Switching Reading Track

**Trigger**:
- Dropdown di current track section
- Dedicated screen "All Reading Tracks"

**Flow:**
```
1. User taps "Switch Track" atau track name
2. List of all tracks displayed:
   - Track name
   - Last read position
   - Last read timestamp
   - Quick stats (total pages read)
3. User selects different track
4. Confirmation (optional):
   - "Pindah ke '[New Track]'?"
5. Active track changes
6. UI updates:
   - Current track display
   - Statistics → dari track baru
   - Graphs → data dari track baru
7. Last position di modul baca → update ke track baru
```

**UI Considerations:**
- Visual distinction untuk active track
- Sort: Recent activity first atau alphabetical
- Quick action buttons per track: Edit, Delete

#### C. Editing Reading Track

**Editable Fields:**
- Name
- Description
- (Optional) Reset position

**Cannot Edit:**
- Reading history (immutable)
- Creation date

**Flow:**
```
1. User taps "Edit" pada track
2. Modal dengan pre-filled values
3. User modifies
4. Save → Validation → Update
5. Toast: "Track berhasil diperbarui"
```

#### D. Deleting Reading Track

**Constraints:**
- Cannot delete if it's the only track
- Must have at least 1 track

**Flow:**
```
1. User taps "Delete" atau swipe action
2. Confirmation dialog:
   - "Hapus reading track '[Name]'?"
   - Warning: "Semua riwayat bacaan akan hilang"
   - Buttons: [Batal] [Hapus]
3. If confirmed:
   - Delete track dan all associated data
   - If active track deleted:
     → Switch to another track (most recent)
   - Toast: "Reading track dihapus"
```

---

### 3.2.5 User Flows - Modul Riwayat (Home)

**Note**: Riwayat adalah Home Page. User selalu land di sini saat buka app.

#### Flow 1: Viewing Reading History & Stats
```
1. User opens app
2. Lands on Home (Riwayat) - default screen
3. Display:
   - Current active track: "Bacaan Saya"
   - Last position: "Al-Baqarah:45"
   - Today's pages count: "5 halaman"
   - Default graph: Harian (30 hari)
4. User scrolls down to view graph
5. User taps "Mingguan" tab
6. Graph transitions to weekly view dengan animation
7. User taps specific bar (misal: hari Senin)
8. Detail tooltip appears: "Senin, 18 Nov • 15 halaman"
9. User explores data, satisfied
10. Scrolls back up, taps "Lanjutkan Membaca"
```

#### Flow 2: Quick Navigation dari Home
```
1. User on Home (Riwayat)
2. Ingin langsung baca Surat Yasin
3. Taps "Pilih Surat" button (Quick Navigation section)
4. Modal opens dengan list surat
5. Searches "Yasin" or scrolls to #36
6. Taps "Yasin"
7. → Immediately push to Baca Quran view at Halaman 440
8. User reads Surat Yasin
9. Options:
   a. Mark "Selesai Baca" → auto back to Home (session saved)
   b. Back button → return to Home (no session saved)
```

#### Flow 3: Creating New Reading Track for Ramadan
```
1. User on Home (Riwayat)
2. Taps "Manage Tracks" button or navigation title
3. Opens "All Reading Tracks" screen
4. Taps "Buat Reading Track Baru"
5. Modal/sheet opens with form
6. Fills form:
   - Name: "Khatam Ramadan 2025"
   - Description: "Target 1x khatam selama Ramadan (20 halaman/hari)"
   - Starting Position: Al-Fatihah:1
7. Taps "Buat"
8. Validation passes
9. Success toast: "Reading track 'Khatam Ramadan 2025' berhasil dibuat"
10. Confirmation dialog: "Pindah ke track baru?"
11. User confirms → Switch to new track
12. Home updates:
    - Title: "Khatam Ramadan 2025"
    - Last position: "Al-Fatihah:1"
    - Stats: Empty (belum ada data)
    - Graph: Empty state
13. User taps "Lanjutkan Membaca"
14. → Push to Baca, starts from page 1
```

#### Flow 4: Switching Between Tracks
```
Scenario: User punya 2 tracks:
  - "Bacaan Harian" (active, currently at Al-Baqarah:100)
  - "Muroja'ah Juz 30" (at An-Nas:6)

1. User on Home (Riwayat)
2. Active track: "Bacaan Harian"
3. Taps navigation title "Bacaan Harian" or track switcher
4. Dropdown/picker opens showing all tracks:
   - "Bacaan Harian" ✓ (active)
     Last: Al-Baqarah:100 • 2 jam lalu
   - "Muroja'ah Juz 30"
     Last: An-Nas:6 • Kemarin
5. User selects "Muroja'ah Juz 30"
6. Home instantly updates:
   - Title: "Muroja'ah Juz 30"
   - Last position: "An-Nas:6"
   - Today's stats: Data from Muroja'ah track
   - Graphs: History from Muroja'ah track
7. User taps "Lanjutkan Membaca"
8. → Push to Baca Quran
9. → Navigate to halaman containing An-Nas:6
10. User reads and marks "Selesai Baca"
11. → Auto back to Home
12. Session recorded to "Muroja'ah Juz 30" track
13. Home shows updated stats for Muroja'ah track
```

#### Flow 5: Returning After Reading Session
```
1. User previously in Baca view, marked "Selesai Baca"
2. → Auto-dismissed back to Home (Riwayat)
3. Home displays updated:
   - Last position: Updated to new position
   - Today's pages: Incremented (+X halaman)
   - Success toast visible: "Progress disimpan • 5 halaman"
   - Graph: New data point added (if applicable)
4. User sees progress update, feels motivated
5. Options:
   a. Continue reading: Tap "Lanjutkan Membaca" again
   b. Explore stats: View graphs
   c. Switch track: Change to different track
   d. Close app: Exit satisfied
```

---

## 4. UI/UX Requirements

### 4.1 Design System

#### Typography
- **Arab Text**: Uthmanic Hafs font atau equivalent
  - Weight: Regular
  - Size: 24pt default (18-32pt range)
  - Line height: 1.8 for readability

- **Headings**: SF Pro Display
  - Sizes: 28pt (H1), 22pt (H2), 18pt (H3)
  - Weight: Semibold or Bold

- **Body Text**: SF Pro Text
  - Size: 16pt (14-22pt range for translation)
  - Weight: Regular
  - Line height: 1.5

#### Color Palette

**Light Mode:**
- Background: #FEFEF8 (warm off-white)
- Surface: #FFFFFF
- Primary Text (Arab): #1A1A1A
- Secondary Text: #6B6B6B
- Accent/Primary Action: #2D6E4E (calm green)
- Borders: #E5E5E5

**Dark Mode:**
- Background: #1A1A1A
- Surface: #2D2D2D
- Primary Text (Arab): #F5F5DC (beige/cream)
- Secondary Text: #A8A8A8
- Accent/Primary Action: #4A9F7A (lighter green)
- Borders: #3D3D3D

#### Spacing
- Base unit: 8pt
- Margins: 16pt (sides), 20pt (top/bottom)
- Component padding: 12pt, 16pt, 24pt
- Between sections: 32pt

#### Components
- **Buttons**:
  - Primary: Filled with accent color, rounded corners (12pt radius)
  - Secondary: Outlined
  - Tertiary: Text only
  - Height: 48pt (minimum tap target)

- **Cards**:
  - Rounded corners: 16pt
  - Shadow: Subtle (0pt 2pt 8pt rgba(0,0,0,0.08))
  - Padding: 16pt

- **Icons**:
  - Size: 24×24pt (standard), 32×32pt (large)
  - Style: SF Symbols atau custom minimal icons

### 4.2 Navigation Structure

**Navigation Pattern**: Single Navigation Stack (No Tab Bar)

**Rationale**:
- Maximizes reading area by removing bottom tab bar
- Riwayat (Home) as primary landing page encourages engagement tracking
- Simple navigation flow: Home ↔ Reading

```
App Structure:
├── Navigation Stack
│   │
│   ├── [Root] Home (Riwayat)
│   │   └── Riwayat View
│   │       ├── Navigation Bar
│   │       │   ├── Title: "Bacaan Saya" (active track name)
│   │       │   └── Settings Icon (top-right)
│   │       │
│   │       ├── Current Track Section (Hero)
│   │       │   ├── Last Read Position (prominent)
│   │       │   ├── Primary CTA: "Lanjutkan Membaca"
│   │       │   └── Track Switcher (dropdown/picker)
│   │       │
│   │       ├── Quick Navigation Shortcuts
│   │       │   ├── "Go to Surat" (opens modal → navigates to Baca)
│   │       │   └── "Go to Juz" (opens modal → navigates to Baca)
│   │       │
│   │       ├── Today's Stats
│   │       │   └── Halaman dibaca hari ini
│   │       │
│   │       ├── Grafik Riwayat Baca
│   │       │   └── Tabs: Harian | Mingguan | Bulanan
│   │       │
│   │       └── Manage Tracks Button
│   │
│   └── [Push] Baca Quran
│       └── Reading View (Full Screen)
│           ├── Navigation Bar
│           │   ├── Back Button: "< Riwayat" (top-left)
│           │   └── Settings Icon (top-right, optional)
│           │
│           ├── Top Bar (metadata, collapsible)
│           │   ├── Nama Surat, Nomor Surat
│           │   ├── Nomor Juz
│           │   ├── Progress Surat & Juz
│           │   └── Nomor Halaman
│           │
│           ├── Main Content Area
│           │   └── Quran Text (Arabic + optional translation)
│           │
│           └── Bottom Bar (auto-hide, toggle with tap)
│               ├── Go to Surat
│               ├── Go to Ayat
│               ├── Go to Juz
│               ├── Previous Page
│               └── Next Page
│
├── Modals/Sheets (Accessible from both screens)
│   ├── Daftar Surat
│   ├── Pilih Ayat (2-step: Surat → Ayat)
│   ├── Daftar Juz
│   ├── All Reading Tracks
│   ├── Create/Edit Track
│   ├── Confirmation Dialogs
│   └── Settings Screen
│       ├── Tema (Light/Dark/Auto)
│       ├── Ukuran Font
│       ├── Keep Screen Awake
│       ├── About App
│       └── Data & Privacy
```

**Navigation Flows**:

1. **Primary Reading Flow**:
   ```
   Home (Riwayat)
   → Tap "Lanjutkan Membaca"
   → Baca Quran (from last position)
   → Read & Swipe pages
   → Tap & Hold ayat → "Selesai Baca"
   → Auto dismiss back to Home (updated stats)
   ```

2. **Quick Navigation Flow**:
   ```
   Home (Riwayat)
   → Tap "Go to Surat" or "Go to Juz"
   → Select from modal
   → Auto navigate to Baca Quran (specific page)
   → Read
   → Back button or "Selesai Baca" → Home
   ```

3. **Browse Mode (Without Marking)**:
   ```
   Home → Lanjutkan Membaca → Baca
   → Browse/read without marking
   → Back button "< Riwayat" → Home
   (No session saved, for casual browsing)
   ```

4. **Track Switching**:
   ```
   Home → Track Switcher dropdown
   → Select different track
   → View updates (stats, graphs, last position)
   → "Lanjutkan Membaca" → Baca from new track's position
   ```

**Benefits of This Structure**:
- **More Screen Real Estate**: No bottom tab bar = larger reading area
- **Focus on Progress**: Home-first encourages users to see their progress
- **Natural Flow**: Read → Mark done → Return to see updated stats
- **Simpler Navigation**: Only 2 main screens (Home & Reading)

### 4.3 Gestures & Interactions

#### Home (Riwayat) View
- **Tap "Lanjutkan Membaca" Button**: Navigate to Baca Quran from last position
- **Tap Quick Nav Buttons** ("Pilih Surat", "Pilih Juz"): Open modal → Navigate to Baca
- **Tap Navigation Title**: Open track switcher dropdown
- **Tap Graph Bar**: Show detail tooltip (date, pages count)
- **Tap Graph Tabs**: Switch between Harian/Mingguan/Bulanan views
- **Swipe Track Item** (in all tracks list): Show Edit/Delete actions
- **Pull to Refresh**: Refresh statistics (optional, if cloud sync added later)
- **Tap Settings Icon**: Navigate to Settings screen

#### Reading (Baca Quran) View

**Navigation Gestures:**
- **Swipe Left/Right**: Previous/Next page (primary navigation method)
  - Exception: Left edge reserved for back gesture
  - Swipe area: Center and right side of screen for pages
- **Swipe from Left Edge**: iOS back gesture → Dismiss to Home (Riwayat)
- **Tap Back Button**: Explicit back to Home (alternative to swipe)

**Reading Interaction:**
- **Tap Ayat**: Toggle terjemahan for that ayat
- **Tap & Hold Ayat**: Show contextual menu with "Selesai Baca" option
- **Tap Empty Area**: Toggle bottom bar visibility (show/hide)
- **Long-press Page Number**: Open quick jump input (type page number)

**Optional (Accessibility):**
- **Pinch**: Zoom in/out (if font size adjustment not sufficient)
- **Pull Down**: Show/refresh metadata (alternative to tap empty area)

**Important Note:**
- Distinguish left edge swipe (back gesture) from full swipe left (prev page)
- Left edge: < 20% of screen width from left → Back
- Rest of screen: Swipe left → Previous page

#### Settings View
- **Tap Settings Items**: Open respective controls
- **Drag Slider**: Adjust font size with live preview
- **Toggle Switches**: Enable/disable options (theme, keep awake)
- **Tap Back**: Return to previous screen (Home or Baca)

### 4.4 Accessibility

- **VoiceOver Support**: All interactive elements labeled
- **Dynamic Type**: Support iOS text size preferences
- **High Contrast**: Compatible dengan high contrast mode
- **Reduce Motion**: Respect reduce motion setting (simpler animations)
- **Minimum Tap Targets**: 44×44pt (iOS standard)

### 4.5 Onboarding

**First Launch Experience:**
```
1. Welcome Screen
   - App name & logo
   - Tagline: "Rutin Baca Al-Quran"
   - Subtitle: "Tracking progress tilawah Anda"
   - "Mulai" button

2. Quick Intro (Optional 2-3 screens)
   - Screen 1: "Baca per Halaman"
     → Visual: Mushaf illustration
     → Text: "Layout sesuai Mushaf Madinah dengan terjemahan"

   - Screen 2: "Tracking Progress"
     → Visual: Graph/stats illustration
     → Text: "Lihat perkembangan bacaan harian Anda"

   - Screen 3: "Multiple Reading Goals"
     → Visual: Multiple tracks illustration
     → Text: "Kelola berbagai tujuan bacaan secara terpisah"

   - [Skip] or [Next] → [Selesai]

3. Initial Setup (Background)
   - Default track auto-created: "Bacaan Saya"
   - Starting position: Al-Fatihah:1
   - Theme: Auto (follow system)
   - Font size: Default (24pt Arab, 16pt translation)

4. Landing Page
   - Screen: Home (Riwayat) ← First screen user sees
   - Display:
     - Navigation title: "Bacaan Saya"
     - Hero section with:
       - "Terakhir dibaca: Al-Fatihah:1"
       - Prominent "Lanjutkan Membaca" button
     - Today's stats: "Belum ada bacaan hari ini"
     - Graph: Empty state dengan hint "Mulai membaca untuk melihat progress"

   - Optional Hints (First-time only):
     - Tooltip on "Lanjutkan Membaca": "Tap untuk mulai membaca"
     - Or: Subtle animation/glow on primary CTA
     - Context: "Tap 'Lanjutkan Membaca' untuk memulai"

5. First Reading Experience
   - User taps "Lanjutkan Membaca"
   - → Navigate to Baca Quran (Halaman 1)
   - First-time hints in reading view:
     - Subtle hint: "Swipe untuk halaman berikutnya" (dismissible)
     - Optional: Brief overlay explaining "Selesai Baca" gesture
```

**Design Principles for Onboarding:**
- **Minimal**: 3 screens max (welcome + 2 intro slides), skip option always available
- **Progressive**: Don't explain everything upfront, let user discover
- **Contextual**: Show hints when relevant (e.g., "Selesai Baca" hint saat user di reading view)
- **Non-intrusive**: Tooltips can be dismissed, no forced tutorials

---

## 5. Technical Requirements

### 5.1 Platform & Technology Stack

**Platform**: iOS 16.0+

**Language & Framework**:
- **Swift**: 5.9+
- **SwiftUI**: Primary UI framework
- **Combine**: Reactive data handling

**Architecture**:
- **MVVM** (Model-View-ViewModel) pattern
- **Repository Pattern** for data abstraction
- **Dependency Injection** for testability

**Libraries/Dependencies** (Recommendations):
- **SwiftData** (iOS 17+) or **Core Data**: Local persistence
- **Charts** (SwiftUI Charts): For reading history graphs
- **Swift Collections**: Advanced data structures (if needed)

### 5.2 Data Storage

**Storage Type**: Full Offline - Local Storage Only

**Technologies**:
- **UserDefaults**: App settings (theme, font size, etc.)
- **Core Data** or **SwiftData**:
  - Reading tracks
  - Reading sessions
  - Last read positions

**Data Entities**:
1. **QuranText** (Static, bundled with app)
   - Surah metadata
   - Verse text (Arabic)
   - Page mappings

2. **Translation** (Static, bundled with app)
   - Verse translations (Indonesian)

3. **ReadingTrack** (Dynamic, user data)
   - Track metadata
   - Last position

4. **ReadingSession** (Dynamic, user data)
   - Session history
   - Timestamps
   - Page counts

**Data Bundling**:
- Quran text + metadata: JSON or SQLite database bundled in app
- Translation: Separate JSON or database
- Total size estimate: ~5-10 MB

### 5.3 Performance Requirements

- **App Launch**: < 2 seconds to ready
- **Page Navigation**: < 100ms transition
- **Terjemahan Toggle**: Instant (< 50ms)
- **Graph Rendering**: < 500ms
- **Search**: < 200ms for surat list search
- **Data Save**: < 100ms for session recording

**Memory**:
- Target: < 100 MB normal usage
- Peak: < 150 MB with graphics

**Battery**:
- Optimize for long reading sessions
- Efficient screen wake management

### 5.4 Data Models (Swift-like Pseudocode)

```swift
// Core Data Entities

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

### 5.5 Key Algorithms

#### 1. Page-to-Verse Mapping
```
Given: Page number
Return: List of verses on that page

Implementation:
- Pre-computed mapping in bundled database
- Query: SELECT * FROM verses WHERE page_number = X
```

#### 2. Verse-to-Page Mapping
```
Given: Surah number, Verse number
Return: Page number

Implementation:
- Lookup in verses table
- Query: SELECT page_number FROM verses
         WHERE surah_number = X AND verse_number = Y
```

#### 3. Progress Calculation - Surah
```
Given: Current page, Current surah
Steps:
1. Get all verses on current page
2. Find highest verse number for current surah on page
3. Calculate: (current_verse / total_verses_in_surah) * 100
```

#### 4. Progress Calculation - Juz
```
Given: Current page, Current juz
Steps:
1. Get start and end pages of juz
2. Calculate: ((current_page - start_page) / (end_page - start_page)) * 100
```

#### 5. Session Validation (Strict Sequential)
```
Given: New end position, Last read position
Steps:
1. Convert positions to absolute verse numbers
   - absolute = (surah_offset + verse_number)
2. Compare: new_position >= last_position
3. If valid: Allow marking
4. If invalid: Show warning
```

#### 6. Statistics Aggregation
```
For Graphs:
1. Daily (30 days):
   - Query sessions WHERE date >= (today - 30 days)
   - GROUP BY date
   - SUM(pages_read)

2. Weekly (this week):
   - Query sessions WHERE week_of_year = current_week
   - GROUP BY day_of_week
   - SUM(pages_read)

3. Monthly (this month):
   - Query sessions WHERE month = current_month
   - GROUP BY week
   - SUM(pages_read)
```
