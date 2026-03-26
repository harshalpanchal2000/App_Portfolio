import SwiftUI

/// FitScreen Design System
/// Inspired by soft pastel card-based wellness UI with rounded corners,
/// bold clean typography, and muted earthy tones.

// MARK: - Color Palette

extension Color {
    // Primary pastels for cards
    static let fsCardGreen    = Color(red: 0.68, green: 0.74, blue: 0.58)  // muted sage
    static let fsCardBlue     = Color(red: 0.73, green: 0.78, blue: 0.90)  // soft lavender-blue
    static let fsCardYellow   = Color(red: 0.91, green: 0.87, blue: 0.65)  // warm cream-yellow
    static let fsCardPink     = Color(red: 0.90, green: 0.80, blue: 0.76)  // soft blush
    static let fsCardMint     = Color(red: 0.75, green: 0.85, blue: 0.80)  // muted mint

    // Backgrounds
    static let fsBackground   = Color(red: 0.93, green: 0.89, blue: 0.85)  // warm beige
    static let fsCardBg       = Color.white
    static let fsSurface      = Color(red: 0.96, green: 0.94, blue: 0.91)  // off-white

    // Text
    static let fsPrimary      = Color(red: 0.15, green: 0.15, blue: 0.15)  // near-black
    static let fsSecondary    = Color(red: 0.45, green: 0.45, blue: 0.45)  // medium gray
    static let fsAccent       = Color(red: 0.20, green: 0.20, blue: 0.20)  // dark for buttons

    // Functional
    static let fsPushup       = Color.fsCardBlue
    static let fsSquat        = Color.fsCardYellow
    static let fsSuccess      = Color(red: 0.55, green: 0.75, blue: 0.55)
    static let fsWarning      = Color(red: 0.90, green: 0.65, blue: 0.45)
}

// MARK: - Typography

extension Font {
    static let fsLargeTitle  = Font.system(size: 32, weight: .bold, design: .rounded)
    static let fsTitle       = Font.system(size: 24, weight: .bold, design: .rounded)
    static let fsHeadline    = Font.system(size: 18, weight: .semibold, design: .rounded)
    static let fsBody        = Font.system(size: 16, weight: .regular, design: .rounded)
    static let fsCaption     = Font.system(size: 13, weight: .regular, design: .rounded)
    static let fsStat        = Font.system(size: 48, weight: .bold, design: .rounded)
    static let fsStatSmall   = Font.system(size: 36, weight: .bold, design: .rounded)
}

// MARK: - Card Modifier

struct FSCardStyle: ViewModifier {
    var backgroundColor: Color = .fsCardBg
    var cornerRadius: CGFloat = 20

    func body(content: Content) -> some View {
        content
            .padding(20)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .shadow(color: .black.opacity(0.04), radius: 8, y: 4)
    }
}

extension View {
    func fsCard(color: Color = .fsCardBg, radius: CGFloat = 20) -> some View {
        modifier(FSCardStyle(backgroundColor: color, cornerRadius: radius))
    }
}

// MARK: - Pill Button Style

struct FSPillButtonStyle: ButtonStyle {
    var bgColor: Color = .fsAccent
    var fgColor: Color = .white

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.fsHeadline)
            .padding(.horizontal, 24)
            .padding(.vertical, 14)
            .background(bgColor)
            .foregroundStyle(fgColor)
            .clipShape(Capsule())
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

// MARK: - Arrow Icon (matching design's small arrow buttons)

struct FSArrowIcon: View {
    var body: some View {
        Image(systemName: "arrow.up.right")
            .font(.system(size: 14, weight: .semibold))
            .foregroundStyle(.fsPrimary)
            .padding(10)
            .background(.white.opacity(0.7))
            .clipShape(Circle())
    }
}
