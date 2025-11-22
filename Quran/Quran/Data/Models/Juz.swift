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
