import SwiftUI

enum BrandFonts {
    // MARK: - Logo (Cormorant Unicase)

    static func logo(size: CGFloat = 28) -> Font {
        .custom("CormorantUnicase-Bold", size: size, relativeTo: .title)
    }

    // MARK: - Headers (Bacasime Antique)

    static func header(size: CGFloat = 22) -> Font {
        .custom("BacasimeAntique-Regular", size: size, relativeTo: .title2)
    }

    static func headerSmall(size: CGFloat = 17) -> Font {
        .custom("BacasimeAntique-Regular", size: size, relativeTo: .headline)
    }

    // MARK: - Body (Baskerville — iOS system font)

    static func body(size: CGFloat = 17) -> Font {
        .custom("Baskerville", size: size, relativeTo: .body)
    }

    static func bodyMedium(size: CGFloat = 15) -> Font {
        .custom("Baskerville-SemiBold", size: size, relativeTo: .subheadline)
    }

    static func caption(size: CGFloat = 13) -> Font {
        .custom("Baskerville", size: size, relativeTo: .caption)
    }

    static func price(size: CGFloat = 17) -> Font {
        .custom("Baskerville-Bold", size: size, relativeTo: .headline)
    }
}
