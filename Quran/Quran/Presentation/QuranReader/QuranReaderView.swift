import SwiftUI

struct QuranReaderView: View {
    @StateObject private var viewModel: QuranReaderViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showSurahList = false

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
        .sheet(isPresented: $showSurahList) {
            NavigationStack {
                SurahListView { surahNumber in
                    viewModel.goToSurah(surahNumber)
                }
            }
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
                showSurahList = true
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
                // Navigate to Juz list (will implement in Phase 7)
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
#Preview {
    QuranReaderView(initialPage: 1, activeTrackID: nil)
}
