import SwiftUI

// MARK: - Preview Catalog
// All previews use real MLB data from the 2025 season and 2026 Spring Training.

// ============================================================================
// MEDIUM WIDGET PREVIEWS (329×155pt) — Primary widget size
// ============================================================================

#Preview("Medium: Live — NYY 4, BOS 3 (WC Game 2)") {
    LEDScoreboardView(game: .sampleLive, size: .medium)
        .frame(width: 329, height: 155)
        .background(Color.black)
}

#Preview("Medium: Pregame — NYM @ TOR (Spring Training Feb 23)") {
    LEDScoreboardView(game: .samplePregame, size: .medium)
        .frame(width: 329, height: 155)
        .background(Color.black)
}

#Preview("Medium: Final — SD 3, CHC 0 (NL Wild Card)") {
    LEDScoreboardView(game: .sampleFinal, size: .medium)
        .frame(width: 329, height: 155)
        .background(Color.black)
}

#Preview("Medium: HOME RUN — LAD 8, CIN 4 (Wild Card)") {
    LEDScoreboardView(game: .sampleHomeRun, size: .medium)
        .frame(width: 329, height: 155)
        .background(Color.black)
}

#Preview("Medium: Extra Innings — PHI 2, MIN 1 (F/10)") {
    LEDScoreboardView(game: .sampleExtraInnings, size: .medium)
        .frame(width: 329, height: 155)
        .background(Color.black)
}

#Preview("Medium: Blowout — TOR 13, TB 4") {
    LEDScoreboardView(game: .sampleBlowout, size: .medium)
        .frame(width: 329, height: 155)
        .background(Color.black)
}

#Preview("Medium: Shutout — CWS 8, WSH 0") {
    LEDScoreboardView(game: .sampleShutout, size: .medium)
        .frame(width: 329, height: 155)
        .background(Color.black)
}

// ============================================================================
// SMALL WIDGET PREVIEWS (155×155pt) — Compact score view
// ============================================================================

#Preview("Small: Live — NYY 4, BOS 3") {
    LEDScoreboardView(game: .sampleLive, size: .small)
        .frame(width: 155, height: 155)
        .background(Color.black)
}

#Preview("Small: Pregame — NYM @ TOR") {
    LEDScoreboardView(game: .samplePregame, size: .small)
        .frame(width: 155, height: 155)
        .background(Color.black)
}

#Preview("Small: Final — SD 3, CHC 0") {
    LEDScoreboardView(game: .sampleFinal, size: .small)
        .frame(width: 155, height: 155)
        .background(Color.black)
}

// ============================================================================
// LARGE WIDGET PREVIEW (329×345pt) — Featured game + additional games
// ============================================================================

#Preview("Large: Multi-Game View") {
    LEDScoreboardView(game: .sampleLive, size: .large)
        .frame(width: 329, height: 345)
        .background(Color.black)
}

// ============================================================================
// LOCK SCREEN PREVIEWS
// ============================================================================

#Preview("Lock Screen: Inline") {
    LEDScoreboardView(game: .sampleLive, size: .lockScreenInline)
        .padding(4)
        .background(Color.black.opacity(0.6))
        .clipShape(Capsule())
}

#Preview("Lock Screen: Circular") {
    LEDScoreboardView(game: .sampleLive, size: .lockScreenCircular)
        .frame(width: 76, height: 76)
        .background(Color.black.opacity(0.6))
        .clipShape(Circle())
}

// ============================================================================
// COMPONENT PREVIEWS — Individual scoreboard elements
// ============================================================================

#Preview("Components: Bases") {
    HStack(spacing: 20) {
        VStack {
            BasesView(runnersOn: [false, false, false], size: 30)
            Text("Empty").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            BasesView(runnersOn: [true, false, false], size: 30)
            Text("1st").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            BasesView(runnersOn: [true, false, true], size: 30)
            Text("Corners").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            BasesView(runnersOn: [true, true, true], size: 30)
            Text("Loaded").font(.caption2).foregroundColor(.gray)
        }
    }
    .padding()
    .background(LEDColors.background)
}

#Preview("Components: Outs") {
    HStack(spacing: 20) {
        VStack {
            OutsView(count: 0)
            Text("0 out").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            OutsView(count: 1)
            Text("1 out").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            OutsView(count: 2)
            Text("2 out").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            OutsView(count: 3)
            Text("3 out").font(.caption2).foregroundColor(.gray)
        }
    }
    .padding()
    .background(LEDColors.background)
}

#Preview("Components: Innings") {
    HStack(spacing: 20) {
        VStack {
            InningView(number: 1, state: .top)
            Text("Top 1st").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            InningView(number: 7, state: .bottom)
            Text("Bot 7th").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            InningView(number: 10, state: .top)
            Text("Top 10th").font(.caption2).foregroundColor(.gray)
        }
    }
    .padding()
    .background(LEDColors.background)
}

#Preview("Components: Count") {
    HStack(spacing: 20) {
        VStack {
            CountView(balls: 0, strikes: 0)
            Text("0-0").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            CountView(balls: 3, strikes: 2)
            Text("Full").font(.caption2).foregroundColor(.gray)
        }
        VStack {
            CountView(balls: 2, strikes: 1)
            Text("2-1").font(.caption2).foregroundColor(.gray)
        }
    }
    .padding()
    .background(LEDColors.background)
}

#Preview("Components: LED Text Sizes") {
    VStack(alignment: .leading, spacing: 8) {
        LEDText("TINY 4x6", size: .tiny)
        LEDText("SMALL 5x7", size: .small)
        LEDText("MEDIUM 7x13", size: .medium)
        LEDText("LARGE 9x18", size: .large)
        LEDText("XLARGE", size: .xlarge)
    }
    .padding()
    .background(LEDColors.background)
}

// ============================================================================
// TEAM COLOR SHOWCASE — All 30 teams
// ============================================================================

#Preview("Team Colors: AL East") {
    VStack(spacing: 0) {
        teamColorRow("BAL", "NYY")
        teamColorRow("BOS", "TB")
        teamColorRow("TOR", "TOR") // repeated to fill
    }
    .frame(width: 329)
    .background(LEDColors.background)
}

#Preview("Team Colors: NL West") {
    VStack(spacing: 0) {
        teamColorRow("LAD", "SF")
        teamColorRow("SD", "AZ")
        teamColorRow("COL", "COL")
    }
    .frame(width: 329)
    .background(LEDColors.background)
}

private func teamColorRow(_ away: String, _ home: String) -> some View {
    let game = GameState(
        id: "color-\(away)-\(home)", status: .live,
        awayAbbrev: away, homeAbbrev: home,
        awayName: TeamData.team(for: away).name, homeName: TeamData.team(for: home).name,
        awayScore: 3, homeScore: 1,
        awayHits: 5, homeHits: 3,
        awayErrors: 0, homeErrors: 0,
        awayRecord: nil, homeRecord: nil,
        inning: 4, inningState: .top, inningOrdinal: "4th",
        outs: 0, balls: 0, strikes: 0,
        runnersOn: [false, false, false],
        pitcher: "", batter: "",
        lastPlayResult: nil, startTime: nil,
        awayProbablePitcher: nil, homeProbablePitcher: nil,
        tvBroadcast: nil, winningPitcher: nil,
        losingPitcher: nil, savePitcher: nil,
        lastUpdated: Date()
    )
    return TeamBannerView(game: game, showScore: true, showRHE: true, fontSize: .large)
}

// ============================================================================
// FULL SHOWCASE — All widget sizes side by side
// ============================================================================

#Preview("Full Showcase: All Sizes") {
    ScrollView {
        VStack(spacing: 24) {
            Text("MEDIUM — Live Game").font(.caption).foregroundColor(.gray)
            LEDScoreboardView(game: .sampleLive, size: .medium)
                .frame(width: 329, height: 155)

            Text("MEDIUM — Home Run").font(.caption).foregroundColor(.gray)
            LEDScoreboardView(game: .sampleHomeRun, size: .medium)
                .frame(width: 329, height: 155)

            Text("MEDIUM — Pregame").font(.caption).foregroundColor(.gray)
            LEDScoreboardView(game: .samplePregame, size: .medium)
                .frame(width: 329, height: 155)

            Text("MEDIUM — Final").font(.caption).foregroundColor(.gray)
            LEDScoreboardView(game: .sampleFinal, size: .medium)
                .frame(width: 329, height: 155)

            Text("MEDIUM — Extra Innings").font(.caption).foregroundColor(.gray)
            LEDScoreboardView(game: .sampleExtraInnings, size: .medium)
                .frame(width: 329, height: 155)

            HStack(spacing: 16) {
                VStack {
                    Text("SMALL — Live").font(.caption).foregroundColor(.gray)
                    LEDScoreboardView(game: .sampleLive, size: .small)
                        .frame(width: 155, height: 155)
                }
                VStack {
                    Text("SMALL — Final").font(.caption).foregroundColor(.gray)
                    LEDScoreboardView(game: .sampleFinal, size: .small)
                        .frame(width: 155, height: 155)
                }
            }

            Text("LARGE — Multi-Game").font(.caption).foregroundColor(.gray)
            LEDScoreboardView(game: .sampleLive, size: .large)
                .frame(width: 329, height: 345)
        }
        .padding()
    }
    .background(Color.black)
}
