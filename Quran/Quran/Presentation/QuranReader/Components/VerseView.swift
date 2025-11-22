import SwiftUI

struct VerseView: View {
    let verse: Verse
    let translation: Translation?
    let fontSize: CGFloat

    @State private var showTranslation = false

    var body: some View {
        VStack(alignment: .trailing, spacing: 12) {
            // Arabic Text (RTL) - Right aligned
            ZStack(alignment: .topTrailing) {
                Text(verse.arabicText)
                    .font(.custom("UthmanTN_v2-0", size: fontSize))
                    .lineSpacing(fontSize * 0.8)
                    .multilineTextAlignment(.trailing)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .environment(\.layoutDirection, .rightToLeft)
                    .padding(.leading, 40) // Space for verse number on the left

                // Verse number badge positioned on the left (start of RTL text)
                Text("\(verse.verseNumber)")
                    .font(.caption)
                    .padding(6)
                    .background(Circle().fill(Color.appAccent.opacity(0.2)))
                    .foregroundColor(.appAccent)
                    .frame(maxWidth: .infinity, alignment: .leading)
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
