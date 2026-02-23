import SwiftUI

// MARK: - Main LED Scoreboard View

/// The complete scoreboard view that composes all elements together,
/// replicating the full LED matrix layout. Adapts to different widget sizes.
///
/// Layout mirrors the Python renderers:
///  ┌──────────────────────────────────┐
///  │ [accent] AWAY            R  H  E │  ← Team banner (teams.py)
///  │ [accent] HOME            R  H  E │
///  ├──────────────────────────────────┤
///  │ P: Sale        ▲         ◇       │  ← Game info area
///  │ AB: Judge     7th  ◇       ◇     │    (game.py)
///  │ 2-1            1 out             │
///  └──────────────────────────────────┘

enum ScoreboardSize {
    /// Small widget (~155x155pt) - compact score only
    case small
    /// Medium widget (~329x155pt) - full scoreboard
    case medium
    /// Large widget (~329x345pt) - scoreboard + extra info
    case large
    /// Lock screen inline
    case lockScreenInline
    /// Lock screen circular
    case lockScreenCircular
}

struct LEDScoreboardView: View {
    let game: GameState
    let size: ScoreboardSize

    var body: some View {
        Group {
            switch size {
            case .small:
                smallLayout
            case .medium:
                mediumLayout
            case .large:
                largeLayout
            case .lockScreenInline:
                lockScreenInlineLayout
            case .lockScreenCircular:
                lockScreenCircularLayout
            }
        }
        .background(LEDColors.background)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
        // Subtle outer glow to simulate the LED panel edge
        .shadow(color: LEDColors.amber.opacity(0.08), radius: 8, x: 0, y: 0)
    }

    private var cornerRadius: CGFloat {
        switch size {
        case .lockScreenInline, .lockScreenCircular: return 8
        default: return 16
        }
    }

    // MARK: - Small Widget

    /// Compact layout: team bars + minimal game state
    private var smallLayout: some View {
        VStack(spacing: 0) {
            TeamBannerView(game: game, showScore: true, showRHE: false, fontSize: .medium)

            if game.status.isActive {
                // Live: show inning + count + bases
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        InningView(number: game.inning, state: game.inningState)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        BasesView(runnersOn: game.runnersOn, size: 24)
                        OutsView(count: game.outs)
                    }
                }
                .padding(8)
            } else if game.status.isComplete {
                // Final
                VStack(spacing: 2) {
                    LEDText("FINAL", color: LEDColors.amber, size: .small)
                    if game.inning != 9 {
                        LEDText("F/\(game.inning)", color: LEDColors.amber, size: .tiny)
                    }
                }
                .padding(8)
            } else {
                // Pregame
                VStack(spacing: 2) {
                    if let time = game.startTime {
                        LEDText(formatTime(time), color: LEDColors.amber, size: .medium)
                    }
                    if let tv = game.tvBroadcast {
                        LEDText(tv, color: LEDColors.amber, size: .tiny)
                    }
                }
                .padding(8)
            }

            Spacer(minLength: 0)
        }
    }

    // MARK: - Medium Widget

    /// Full scoreboard layout matching the 128x64 LED matrix
    private var mediumLayout: some View {
        VStack(spacing: 0) {
            TeamBannerView(game: game, showScore: true, showRHE: true, fontSize: .large)

            if game.status.isActive {
                liveGameArea
            } else if game.status.isComplete {
                finalGameArea
            } else {
                pregameArea
            }
        }
    }

    /// Live game: pitcher, batter, count, bases, outs, inning
    private var liveGameArea: some View {
        HStack(alignment: .top, spacing: 0) {
            // Left side: pitcher + batter info (like atbat area on LED)
            VStack(alignment: .leading, spacing: 3) {
                // Pitcher
                HStack(spacing: 2) {
                    LEDText("P:", color: LEDColors.amber, size: .small)
                    LEDText(game.pitcher, color: LEDColors.amber, size: .small)
                }

                // Batter
                HStack(spacing: 2) {
                    LEDText("AB:", color: LEDColors.amber, size: .small)
                    if let result = game.lastPlayResult, !result.isEmpty {
                        playResultText(result)
                    } else {
                        LEDText(game.batter, color: LEDColors.amber, size: .small)
                    }
                }

                // Count
                CountView(balls: game.balls, strikes: game.strikes)
            }
            .padding(.leading, 8)
            .padding(.top, 6)

            Spacer()

            // Right side: inning + bases + outs
            VStack(alignment: .trailing, spacing: 4) {
                HStack(spacing: 10) {
                    InningView(number: game.inning, state: game.inningState)
                    BasesView(runnersOn: game.runnersOn, size: 28)
                }
                OutsView(count: game.outs)
            }
            .padding(.trailing, 8)
            .padding(.top, 6)
        }
        .padding(.bottom, 6)
    }

    /// Final: show "FINAL" with winning/losing pitcher
    private var finalGameArea: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                if let wp = game.winningPitcher {
                    HStack(spacing: 2) {
                        LEDText("W:", color: LEDColors.amber, size: .small)
                        LEDText(wp, color: LEDColors.amber, size: .small)
                    }
                }
                if let lp = game.losingPitcher {
                    HStack(spacing: 2) {
                        LEDText("L:", color: LEDColors.amber, size: .small)
                        LEDText(lp, color: LEDColors.amber, size: .small)
                    }
                }
                if let sv = game.savePitcher {
                    HStack(spacing: 2) {
                        LEDText("SV:", color: LEDColors.amber, size: .small)
                        LEDText(sv, color: LEDColors.amber, size: .small)
                    }
                }
            }
            .padding(.leading, 8)

            Spacer()

            VStack(spacing: 2) {
                LEDText("FINAL", color: LEDColors.amber, size: .medium)
                if game.inning != 9 {
                    LEDText("F/\(game.inning)", color: LEDColors.amber, size: .small)
                }
            }
            .padding(.trailing, 8)
        }
        .padding(.vertical, 6)
    }

    /// Pregame: start time, probable pitchers, broadcast
    private var pregameArea: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                if let awayP = game.awayProbablePitcher {
                    LEDText(awayP, color: LEDColors.amber, size: .tiny)
                }
                if let homeP = game.homeProbablePitcher {
                    LEDText(homeP, color: LEDColors.amber, size: .tiny)
                }
            }
            .padding(.leading, 8)
            .lineLimit(1)

            Spacer()

            VStack(alignment: .trailing, spacing: 3) {
                if let time = game.startTime {
                    LEDText(formatTime(time), color: LEDColors.amber, size: .medium)
                }
                if let tv = game.tvBroadcast {
                    LEDText(tv, color: LEDColors.amber, size: .tiny)
                }
            }
            .padding(.trailing, 8)
        }
        .padding(.vertical, 6)
    }

    // MARK: - Large Widget

    /// Large widget: scoreboard on top, additional info below
    private var largeLayout: some View {
        VStack(spacing: 0) {
            mediumLayout

            // Divider line (like the LED scoreboard's separator lines)
            Rectangle()
                .fill(LEDColors.amber.opacity(0.2))
                .frame(height: 1)
                .padding(.horizontal, 4)

            // Extra space for more games or standings
            VStack(alignment: .leading, spacing: 8) {
                if game.status.isActive {
                    // Show more game detail
                    HStack {
                        LEDText("Pitch: --", color: LEDColors.white, size: .tiny)
                        Spacer()
                        if let result = game.lastPlayResult {
                            playResultText(result)
                        }
                    }
                }
            }
            .padding(8)

            Spacer(minLength: 0)
        }
    }

    // MARK: - Lock Screen Widgets

    /// Lock screen inline: minimal "NYY 3 BOS 5 B7"
    private var lockScreenInlineLayout: some View {
        HStack(spacing: 4) {
            Text(game.awayAbbrev)
                .font(.caption2.bold())
            Text("\(game.awayScore)")
                .font(.caption2)
            Text(game.homeAbbrev)
                .font(.caption2.bold())
            Text("\(game.homeScore)")
                .font(.caption2)
            if game.status.isActive {
                Text(game.inningState.isTop ? "▲" : "▼")
                    .font(.system(size: 6))
                Text("\(game.inning)")
                    .font(.caption2)
            } else if game.status.isComplete {
                Text("F")
                    .font(.caption2)
            }
        }
    }

    /// Lock screen circular: score in a circle
    private var lockScreenCircularLayout: some View {
        VStack(spacing: 1) {
            HStack(spacing: 3) {
                Text(game.awayAbbrev)
                    .font(.system(size: 9, weight: .bold))
                Text("\(game.awayScore)")
                    .font(.system(size: 9))
            }
            HStack(spacing: 3) {
                Text(game.homeAbbrev)
                    .font(.system(size: 9, weight: .bold))
                Text("\(game.homeScore)")
                    .font(.system(size: 9))
            }
            if game.status.isActive {
                HStack(spacing: 1) {
                    Text(game.inningState.isTop ? "▲" : "▼")
                        .font(.system(size: 5))
                    Text("\(game.inning)")
                        .font(.system(size: 7))
                }
            } else if game.status.isComplete {
                Text("F")
                    .font(.system(size: 7, weight: .bold))
            }
        }
    }

    // MARK: - Helpers

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: date)
    }

    @ViewBuilder
    private func playResultText(_ result: String) -> some View {
        let display = playResultDisplay(result)
        LEDText(display.text, color: display.color, size: .small)
    }

    private func playResultDisplay(_ result: String) -> (text: String, color: Color) {
        switch result {
        case "home_run":
            return ("HOME RUN!", LEDColors.amber)
        case "strikeout", "strikeout_swinging":
            return ("K", LEDColors.red)
        case "strikeout_looking":
            return ("Kꓘ", LEDColors.red)
        case "single":
            return ("SINGLE", LEDColors.amber)
        case "double":
            return ("DOUBLE", LEDColors.amber)
        case "triple":
            return ("TRIPLE", LEDColors.amber)
        case "walk":
            return ("WALK", LEDColors.amber)
        case "hit_by_pitch":
            return ("HBP", LEDColors.amber)
        default:
            return (result.replacingOccurrences(of: "_", with: " ").uppercased(), LEDColors.amber)
        }
    }
}

// MARK: - Previews

#Preview("Medium - Live Game") {
    LEDScoreboardView(game: .sampleLive, size: .medium)
        .frame(width: 329, height: 155)
        .padding()
        .background(Color.black)
}

#Preview("Medium - Pregame") {
    LEDScoreboardView(game: .samplePregame, size: .medium)
        .frame(width: 329, height: 155)
        .padding()
        .background(Color.black)
}

#Preview("Medium - Final") {
    LEDScoreboardView(game: .sampleFinal, size: .medium)
        .frame(width: 329, height: 155)
        .padding()
        .background(Color.black)
}

#Preview("Small - Live") {
    LEDScoreboardView(game: .sampleLive, size: .small)
        .frame(width: 155, height: 155)
        .padding()
        .background(Color.black)
}

#Preview("Small - Pregame") {
    LEDScoreboardView(game: .samplePregame, size: .small)
        .frame(width: 155, height: 155)
        .padding()
        .background(Color.black)
}

#Preview("Large - Live") {
    LEDScoreboardView(game: .sampleLive, size: .large)
        .frame(width: 329, height: 345)
        .padding()
        .background(Color.black)
}

#Preview("Home Run") {
    LEDScoreboardView(game: .sampleHomeRun, size: .medium)
        .frame(width: 329, height: 155)
        .padding()
        .background(Color.black)
}
