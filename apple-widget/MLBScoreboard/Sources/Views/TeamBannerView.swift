import SwiftUI

// MARK: - Team Banner

/// Renders the team name bars at the top of the scoreboard — the colored strips
/// with team abbreviation, accent stripe, and score. Directly maps to the Python
/// scoreboard's render_team_banner function and teams.background/accent/name/runs layout.
struct TeamBannerView: View {
    let game: GameState
    let showScore: Bool
    let showRHE: Bool
    let fontSize: LEDFontSize

    init(game: GameState, showScore: Bool = true, showRHE: Bool = true, fontSize: LEDFontSize = .large) {
        self.game = game
        self.showScore = showScore
        self.showRHE = showRHE
        self.fontSize = fontSize
    }

    private var awayTeam: TeamData { TeamData.team(for: game.awayAbbrev) }
    private var homeTeam: TeamData { TeamData.team(for: game.homeAbbrev) }

    var body: some View {
        VStack(spacing: 0) {
            // Away team bar
            teamRow(
                teamData: awayTeam,
                abbrev: game.awayAbbrev,
                score: game.awayScore,
                hits: game.awayHits,
                errors: game.awayErrors
            )

            // Home team bar
            teamRow(
                teamData: homeTeam,
                abbrev: game.homeAbbrev,
                score: game.homeScore,
                hits: game.homeHits,
                errors: game.homeErrors
            )
        }
    }

    private func teamRow(teamData: TeamData, abbrev: String, score: Int, hits: Int, errors: Int) -> some View {
        HStack(spacing: 0) {
            // Accent stripe (2px wide on LED, proportional here)
            Rectangle()
                .fill(teamData.accentColor)
                .frame(width: 3)

            // Team abbreviation
            LEDText(abbrev.uppercased(), color: teamData.textColor, size: fontSize, glow: false)
                .padding(.leading, 4)
                .lineLimit(1)

            Spacer()

            if showScore {
                HStack(spacing: 6) {
                    if showRHE && game.status != .pregame {
                        // R H E columns
                        LEDText("\(hits)", color: teamData.textColor, size: rheFontSize, glow: false)
                        LEDText("\(errors)", color: teamData.textColor, size: rheFontSize, glow: false)
                    }
                    // Runs (largest, rightmost)
                    LEDText("\(score)", color: teamData.textColor, size: fontSize, glow: false)
                        .frame(minWidth: 16, alignment: .trailing)
                }
                .padding(.trailing, 4)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: bannerHeight)
        .background(teamData.homeColor)
    }

    private var bannerHeight: CGFloat {
        switch fontSize {
        case .tiny, .small: return 16
        case .medium: return 20
        case .large: return 24
        case .xlarge: return 30
        }
    }

    private var rheFontSize: LEDFontSize {
        switch fontSize {
        case .xlarge: return .medium
        case .large: return .small
        default: return .tiny
        }
    }
}

// MARK: - RHE Header (optional column labels)

struct RHEHeader: View {
    let fontSize: LEDFontSize
    let color: Color

    init(fontSize: LEDFontSize = .tiny, color: Color = LEDColors.amber.opacity(0.5)) {
        self.fontSize = fontSize
        self.color = color
    }

    var body: some View {
        HStack(spacing: 6) {
            LEDText("H", color: color, size: fontSize, glow: false)
            LEDText("E", color: color, size: fontSize, glow: false)
            LEDText("R", color: color, size: fontSize, glow: false)
                .frame(minWidth: 16, alignment: .trailing)
        }
        .padding(.trailing, 4)
    }
}

// MARK: - Previews

#Preview("Team Banner - Live") {
    VStack(spacing: 0) {
        TeamBannerView(game: .sampleLive)
    }
    .background(LEDColors.background)
}

#Preview("Team Banner - Large Score") {
    let game = GameState(
        id: "1", status: .live,
        awayAbbrev: "LAD", homeAbbrev: "COL",
        awayName: "Dodgers", homeName: "Rockies",
        awayScore: 14, homeScore: 3,
        awayHits: 18, homeHits: 6,
        awayErrors: 0, homeErrors: 2,
        awayRecord: nil, homeRecord: nil,
        inning: 8, inningState: .top, inningOrdinal: "8th",
        outs: 0, balls: 0, strikes: 0,
        runnersOn: [false, false, false],
        pitcher: "", batter: "",
        lastPlayResult: nil, startTime: nil,
        awayProbablePitcher: nil, homeProbablePitcher: nil,
        tvBroadcast: nil, winningPitcher: nil,
        losingPitcher: nil, savePitcher: nil,
        lastUpdated: Date()
    )
    TeamBannerView(game: game)
        .background(LEDColors.background)
}
