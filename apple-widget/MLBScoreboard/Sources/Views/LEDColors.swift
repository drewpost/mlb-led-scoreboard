import SwiftUI

// MARK: - LED Scoreboard Color Palette

/// Colors that define the LED scoreboard aesthetic, directly from scoreboard.example.json
enum LEDColors {
    // The signature dark scoreboard background — rgb(7, 14, 25)
    static let background = Color(red: 7/255, green: 14/255, blue: 25/255)

    // The classic amber/yellow LED color — rgb(255, 235, 59)
    static let amber = Color(red: 255/255, green: 235/255, blue: 59/255)

    // Secondary text (white LEDs)
    static let white = Color(red: 255/255, green: 255/255, blue: 255/255)

    // Strikeout text
    static let red = Color(red: 255/255, green: 0/255, blue: 0/255)

    // No-hitter indicator
    static let softRed = Color(red: 255/255, green: 110/255, blue: 110/255)

    // Standings green background
    static let standingsGreen = Color(red: 37/255, green: 102/255, blue: 30/255)

    // Network error background
    static let errorRed = Color(red: 255/255, green: 0/255, blue: 0/255)

    // The LED "glow" effect — a subtle bloom around lit pixels
    static func glow(for color: Color, radius: CGFloat = 2, opacity: Double = 0.4) -> some View {
        color.opacity(opacity).blur(radius: radius)
    }
}

// MARK: - LED Pixel Style Modifier

/// Applies the LED "lit pixel" aesthetic: a subtle glow behind each element
struct LEDGlowModifier: ViewModifier {
    let color: Color
    let intensity: Double

    func body(content: Content) -> some View {
        content
            .shadow(color: color.opacity(intensity), radius: 1.5, x: 0, y: 0)
            .shadow(color: color.opacity(intensity * 0.5), radius: 3, x: 0, y: 0)
    }
}

extension View {
    /// Apply the LED glow effect to simulate backlit LED pixels
    func ledGlow(_ color: Color = LEDColors.amber, intensity: Double = 0.6) -> some View {
        modifier(LEDGlowModifier(color: color, intensity: intensity))
    }
}
