import SwiftUI

// MARK: - Inning Display

/// Renders the inning number with a top/bottom arrow indicator,
/// exactly like the Python scoreboard's _render_inning_display
struct InningView: View {
    let number: Int
    let state: InningState
    let color: Color

    init(number: Int, state: InningState, color: Color = LEDColors.amber) {
        self.number = number
        self.state = state
        self.color = color
    }

    var body: some View {
        VStack(spacing: 1) {
            // Top arrow (filled when top of inning)
            InningArrow(direction: .up, active: state.isTop, color: color)

            // Inning number
            LEDText("\(number)", color: color, size: .small)

            // Bottom arrow (filled when bottom of inning)
            InningArrow(direction: .down, active: state.isBottom, color: color)
        }
        .ledGlow(color, intensity: 0.4)
    }
}

/// The small triangle arrow that indicates top or bottom of inning
struct InningArrow: View {
    enum Direction {
        case up, down
    }

    let direction: Direction
    let active: Bool
    let color: Color

    var body: some View {
        Triangle(direction: direction)
            .if(active) { view in
                view.fill(color)
            }
            .if(!active) { view in
                view.stroke(color.opacity(0.3), lineWidth: 0.8)
            }
            .frame(width: 7, height: 4)
    }
}

struct Triangle: Shape {
    let direction: InningArrow.Direction

    func path(in rect: CGRect) -> Path {
        var path = Path()
        switch direction {
        case .up:
            path.move(to: CGPoint(x: rect.midX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        case .down:
            path.move(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        }
        path.closeSubpath()
        return path
    }
}

// MARK: - Previews

#Preview("Top 7th") {
    ZStack {
        LEDColors.background
        InningView(number: 7, state: .top)
    }
    .frame(width: 30, height: 40)
}

#Preview("Bottom 3rd") {
    ZStack {
        LEDColors.background
        InningView(number: 3, state: .bottom)
    }
    .frame(width: 30, height: 40)
}
