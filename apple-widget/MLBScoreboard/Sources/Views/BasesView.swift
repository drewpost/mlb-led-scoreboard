import SwiftUI

// MARK: - Diamond Bases Indicator

/// Renders the classic diamond-shaped base indicators from the LED scoreboard.
/// Empty bases show as outlines, occupied bases are filled — exactly like the Python renderer.
struct BasesView: View {
    let runnersOn: [Bool] // [1B, 2B, 3B]
    let color: Color
    let size: CGFloat

    init(runnersOn: [Bool], color: Color = LEDColors.amber, size: CGFloat = 12) {
        self.runnersOn = runnersOn
        self.color = color
        self.size = size
    }

    var body: some View {
        // Layout: diamond arrangement
        //     [2B]
        //  [3B]  [1B]
        let baseSize = size * 0.65

        VStack(spacing: -baseSize * 0.15) {
            // Second base (top center)
            BaseDiamond(filled: runnersOn.count > 1 && runnersOn[1], color: color, size: baseSize)

            // Third base (left) and First base (right)
            HStack(spacing: baseSize * 0.2) {
                BaseDiamond(filled: runnersOn.count > 2 && runnersOn[2], color: color, size: baseSize)
                BaseDiamond(filled: runnersOn.count > 0 && runnersOn[0], color: color, size: baseSize)
            }
        }
        .ledGlow(color, intensity: 0.4)
    }
}

/// A single diamond-shaped base, matching the Python scoreboard's outline + fill rendering
struct BaseDiamond: View {
    let filled: Bool
    let color: Color
    let size: CGFloat

    var body: some View {
        Diamond()
            .if(filled) { view in
                view.fill(color)
            }
            .if(!filled) { view in
                view.stroke(color, lineWidth: 1.2)
            }
            .frame(width: size, height: size)
    }
}

/// Diamond shape matching the LED scoreboard's base rendering
struct Diamond: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let midX = rect.midX
        let midY = rect.midY
        path.move(to: CGPoint(x: midX, y: rect.minY))      // top
        path.addLine(to: CGPoint(x: rect.maxX, y: midY))     // right
        path.addLine(to: CGPoint(x: midX, y: rect.maxY))     // bottom
        path.addLine(to: CGPoint(x: rect.minX, y: midY))     // left
        path.closeSubpath()
        return path
    }
}

// MARK: - Previews

#Preview("Bases - Runners on corners") {
    ZStack {
        LEDColors.background
        BasesView(runnersOn: [true, false, true], size: 40)
    }
    .frame(width: 80, height: 80)
}

#Preview("Bases - Loaded") {
    ZStack {
        LEDColors.background
        BasesView(runnersOn: [true, true, true], size: 40)
    }
    .frame(width: 80, height: 80)
}

#Preview("Bases - Empty") {
    ZStack {
        LEDColors.background
        BasesView(runnersOn: [false, false, false], size: 40)
    }
    .frame(width: 80, height: 80)
}
