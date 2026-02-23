import SwiftUI

// MARK: - LED Pixel Font Rendering

/// Renders text with a pixel/bitmap font aesthetic, mimicking the BDF fonts on the LED matrix.
/// Uses SF Mono or Menlo at small sizes with careful tracking to create the chunky pixel look.
struct LEDText: View {
    let text: String
    let color: Color
    let size: LEDFontSize
    let glow: Bool

    init(_ text: String, color: Color = LEDColors.amber, size: LEDFontSize = .small, glow: Bool = true) {
        self.text = text
        self.color = color
        self.size = size
        self.glow = glow
    }

    var body: some View {
        Text(text)
            .font(.custom("Menlo-Bold", size: size.pointSize))
            .tracking(size.tracking)
            .foregroundColor(color)
            .if(glow) { view in
                view.ledGlow(color)
            }
    }
}

enum LEDFontSize {
    /// 4x6 equivalent — smallest LED font, used for pitch info, counts
    case tiny

    /// 5x7 equivalent — used for batter/pitcher names, pregame text
    case small

    /// 7x13 equivalent — default body text
    case medium

    /// 9x18B equivalent — bold team names and scores
    case large

    /// Extra large — for prominent score displays in larger widgets
    case xlarge

    var pointSize: CGFloat {
        switch self {
        case .tiny:   return 8
        case .small:  return 10
        case .medium: return 13
        case .large:  return 16
        case .xlarge: return 22
        }
    }

    var tracking: CGFloat {
        switch self {
        case .tiny:   return 0.5
        case .small:  return 0.5
        case .medium: return 0.8
        case .large:  return 1.0
        case .xlarge: return 1.2
        }
    }
}

// MARK: - Conditional View Modifier

extension View {
    @ViewBuilder
    func `if`<Transform: View>(_ condition: Bool, transform: (Self) -> Transform) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}
