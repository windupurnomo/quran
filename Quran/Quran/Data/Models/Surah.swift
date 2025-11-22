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
