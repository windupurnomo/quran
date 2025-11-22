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
                if let lastVerse = viewModel.lastReadVerse,
                   let trackID = viewModel.activeTrack?.id {
                    QuranReaderView(
                        initialPage: lastVerse.pageNumber,
                        activeTrackID: trackID
                    )
                }
            }
            .navigationDestination(isPresented: $navigateToSurahList) {
                SurahListView { surahNumber in
                    // Navigate to reader at selected surah
                    if let verse = QuranRepository.shared.getVerse(surah: surahNumber, verse: 1) {
                        viewModel.lastReadVerse = verse
                        navigateToReader = true
                    }
                }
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
