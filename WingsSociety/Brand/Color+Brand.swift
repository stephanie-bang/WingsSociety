import SwiftUI

extension Color {
    enum brand {
        // MARK: - Palette

        static let tenderStem    = Color(red: 0xC1/255, green: 0xCE/255, blue: 0xBC/255)  // #C1CEBC
        static let moonlightJade = Color(red: 0xC5/255, green: 0xD5/255, blue: 0xD1/255)  // #C5D5D1
        static let darkSea       = Color(red: 0x26/255, green: 0x4E/255, blue: 0x54/255)  // #264E54
        static let cloudDancer   = Color(red: 0xED/255, green: 0xE8/255, blue: 0xE4/255)  // #EDE8E4
        static let moonlessNight = Color(red: 0x3C/255, green: 0x3C/255, blue: 0x43/255)  // #3C3C43

        // MARK: - Semantic Aliases

        static let primary       = darkSea
        static let text          = moonlessNight
        static let textSecondary = moonlessNight.opacity(0.6)
        static let background    = cloudDancer
        static let secondary     = tenderStem
        static let tertiary      = moonlightJade
    }
}

extension LinearGradient {
    /// Feed cards, Profile grid — Tender Stem → Moonlight Jade at 0.5 opacity
    static let brandContent = LinearGradient(
        colors: [
            Color.brand.tenderStem.opacity(0.5),
            Color.brand.moonlightJade.opacity(0.5)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    /// Marketplace cards — Moonlight Jade → Tender Stem at 0.4 opacity
    static let brandShop = LinearGradient(
        colors: [
            Color.brand.moonlightJade.opacity(0.4),
            Color.brand.tenderStem.opacity(0.4)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
