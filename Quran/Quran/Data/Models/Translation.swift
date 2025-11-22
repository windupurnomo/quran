import Foundation

struct Translation: Identifiable, Codable {
    let verseId: Int
    let text: String

    var id: Int { verseId }
}
