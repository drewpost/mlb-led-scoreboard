import SwiftUI

// MARK: - Outs Indicator

/// Renders the out count as small squares, matching the LED scoreboard's out circle rendering.
/// On the real LED board these are small squares (despite being called "circles" in code).
struct OutsView: View {
    let count: Int // 0-3
    let color: Color

    init(count: Int, color: Color = LEDColors.amber) {
        self.count = count
        self.color = color
    }

    var body: some View {
        HStack(spacing: 3) {
            ForEach(0..<3, id: \.self) { index in
                OutIndicator(filled: index < count, color: color)
            }
        }
        .ledGlow(color, intensity: 0.3)
    }
}

struct OutIndicator: View {
    let filled: Bool
    let color: Color

    var body: some View {
        RoundedRectangle(cornerRadius: 1)
            .if(filled) { view in
                view.fill(color)
            }
            .if(!filled) { view in
                view.stroke(color, lineWidth: 1)
            }
            .frame(width: 6, height: 6)
    }
}

// MARK: - Count Display (Balls-Strikes)

/// Renders the ball-strike count in LED amber text
struct CountView: View {
    let balls: Int
    let strikes: Int
    let color: Color

    init(balls: Int, strikes: Int, color: Color = LEDColors.amber) {
        self.balls = balls
        self.strikes = strikes
        self.color = color
    }

    var body: some View {
        LEDText("\(balls)-\(strikes)", color: color, size: .small)
    }
}

// MARK: - Previews

#Preview("Outs - 1 out") {
    ZStack {
        LEDColors.background
        OutsView(count: 1)
    }
    .frame(width: 40, height: 20)
}

#Preview("Count - 3-2") {
    ZStack {
        LEDColors.background
        CountView(balls: 3, strikes: 2)
    }
    .frame(width: 40, height: 20)
}
