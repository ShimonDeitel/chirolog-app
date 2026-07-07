import SwiftUI

/// Unique visual identity for Chiro Visit Log: therapeutic teal with warm amber.
enum Theme {
    static let accent = Color(hex: "#3E8E7E")
    static let accentSecondary = Color(hex: "#C97B3E")
    static let background = Color(hex: "#EBF5F2")
    static let ink = Color(hex: "#0F211C")

    static var titleFont: Font {
        Font.system(.largeTitle, design: .serif).weight(.bold)
    }

    static var bodyFont: Font {
        Font.system(.body, design: .serif)
    }

    static var cardCornerRadius: CGFloat { 18 }
}

extension Color {
    init(hex: String) {
        let s = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var v: UInt64 = 0
        Scanner(string: s).scanHexInt64(&v)
        let r = Double((v >> 16) & 0xFF) / 255.0
        let g = Double((v >> 8) & 0xFF) / 255.0
        let b = Double(v & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
