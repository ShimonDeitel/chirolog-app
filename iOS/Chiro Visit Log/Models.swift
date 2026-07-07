import Foundation

struct VisitItem: Identifiable, Codable, Equatable {
    var id: UUID
    var dateAdded: Date
    var areaAdjusted: String
    var painBefore: String
    var painAfter: String
    var notes: String

    init(id: UUID = UUID(), dateAdded: Date = Date(), areaAdjusted: String, painBefore: String, painAfter: String, notes: String) {
        self.id = id
        self.dateAdded = dateAdded
        self.areaAdjusted = areaAdjusted
        self.painBefore = painBefore
        self.painAfter = painAfter
        self.notes = notes
    }

    static func blank() -> VisitItem {
        VisitItem(areaAdjusted: "", painBefore: "", painAfter: "", notes: "")
    }
}
