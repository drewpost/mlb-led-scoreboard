import WidgetKit
import SwiftUI

// MARK: - Widget Definition

/// The main MLB Scoreboard widget, available in small, medium, and large sizes.
/// Replicates the LED matrix scoreboard look on the home screen.
struct ScoreboardWidget: Widget {
    let kind: String = "MLBScoreboardWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: ScoreboardTimelineProvider()) { entry in
            ScoreboardWidgetEntryView(entry: entry)
                .containerBackground(LEDColors.background, for: .widget)
        }
        .configurationDisplayName("MLB Scoreboard")
        .description("Live baseball scores with the classic LED scoreboard look.")
        .supportedFamilies([
            .systemSmall,
            .systemMedium,
            .systemLarge,
            .accessoryInline,
            .accessoryCircular,
        ])
    }
}

// MARK: - Timeline Entry

struct ScoreboardEntry: TimelineEntry {
    let date: Date
    let game: GameState?
    let allGames: [GameState]

    static let placeholder = ScoreboardEntry(
        date: Date(),
        game: .sampleLive,
        allGames: GameState.sampleGames
    )
}

// MARK: - Timeline Provider

struct ScoreboardTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> ScoreboardEntry {
        .placeholder
    }

    func getSnapshot(in context: Context, completion: @escaping (ScoreboardEntry) -> Void) {
        completion(.placeholder)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ScoreboardEntry>) -> Void) {
        Task {
            do {
                let games = try await MLBStatsAPI.shared.fetchSchedule()

                // Find the most interesting game: prefer live, then pregame, then final
                let featured = games.sorted { lhs, rhs in
                    gameInterestScore(lhs) > gameInterestScore(rhs)
                }.first

                let entry = ScoreboardEntry(
                    date: Date(),
                    game: featured ?? games.first,
                    allGames: games
                )

                // Refresh rate depends on game state:
                // - Live game: every 5 minutes (WidgetKit minimum is ~5 min)
                // - Pregame: every 15 minutes
                // - No games: every 30 minutes
                let refreshInterval: TimeInterval
                if let game = featured, game.status.isActive {
                    refreshInterval = 5 * 60
                } else if games.contains(where: { $0.status == .pregame }) {
                    refreshInterval = 15 * 60
                } else {
                    refreshInterval = 30 * 60
                }

                let nextUpdate = Date().addingTimeInterval(refreshInterval)
                let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
                completion(timeline)
            } catch {
                // On error, show placeholder and retry in 10 minutes
                let entry = ScoreboardEntry(date: Date(), game: nil, allGames: [])
                let timeline = Timeline(entries: [entry], policy: .after(Date().addingTimeInterval(600)))
                completion(timeline)
            }
        }
    }

    /// Score how "interesting" a game is for widget display priority
    private func gameInterestScore(_ game: GameState) -> Int {
        switch game.status {
        case .live:     return 100  // Live games always win
        case .warmup:   return 90
        case .delayed:  return 80
        case .pregame:  return 50
        case .final_:   return 30
        default:        return 10
        }
    }
}

// MARK: - Widget Entry View

struct ScoreboardWidgetEntryView: View {
    var entry: ScoreboardEntry

    @Environment(\.widgetFamily) var family

    var body: some View {
        if let game = entry.game {
            switch family {
            case .systemSmall:
                LEDScoreboardView(game: game, size: .small)
            case .systemMedium:
                LEDScoreboardView(game: game, size: .medium)
            case .systemLarge:
                largeFamilyView(game: game)
            case .accessoryInline:
                LEDScoreboardView(game: game, size: .lockScreenInline)
            case .accessoryCircular:
                LEDScoreboardView(game: game, size: .lockScreenCircular)
            default:
                LEDScoreboardView(game: game, size: .medium)
            }
        } else {
            noGamesView
        }
    }

    /// Large widget: show featured game + additional games below
    private func largeFamilyView(game: GameState) -> some View {
        VStack(spacing: 8) {
            LEDScoreboardView(game: game, size: .medium)

            // Divider
            Rectangle()
                .fill(LEDColors.amber.opacity(0.15))
                .frame(height: 1)
                .padding(.horizontal, 8)

            // Additional games (compact list)
            VStack(spacing: 4) {
                ForEach(otherGames(excluding: game).prefix(3)) { otherGame in
                    CompactGameRow(game: otherGame)
                }
            }
            .padding(.horizontal, 8)

            Spacer(minLength: 0)
        }
    }

    /// Compact single-line game row for the large widget
    private func otherGames(excluding game: GameState) -> [GameState] {
        entry.allGames.filter { $0.id != game.id }
    }

    private var noGamesView: some View {
        VStack(spacing: 4) {
            LEDText("MLB", color: LEDColors.amber, size: .large)
            LEDText("No games today", color: LEDColors.amber, size: .tiny)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Compact Game Row (for large widget)

/// A single-line game summary used in the large widget's game list
struct CompactGameRow: View {
    let game: GameState

    private var awayTeam: TeamData { TeamData.team(for: game.awayAbbrev) }
    private var homeTeam: TeamData { TeamData.team(for: game.homeAbbrev) }

    var body: some View {
        HStack(spacing: 0) {
            // Away
            HStack(spacing: 4) {
                Circle()
                    .fill(awayTeam.homeColor)
                    .frame(width: 6, height: 6)
                LEDText(game.awayAbbrev, color: LEDColors.amber, size: .tiny, glow: false)
                LEDText("\(game.awayScore)", color: LEDColors.amber, size: .tiny, glow: false)
                    .frame(width: 16, alignment: .trailing)
            }

            LEDText(" @ ", color: LEDColors.amber.opacity(0.5), size: .tiny, glow: false)

            // Home
            HStack(spacing: 4) {
                Circle()
                    .fill(homeTeam.homeColor)
                    .frame(width: 6, height: 6)
                LEDText(game.homeAbbrev, color: LEDColors.amber, size: .tiny, glow: false)
                LEDText("\(game.homeScore)", color: LEDColors.amber, size: .tiny, glow: false)
                    .frame(width: 16, alignment: .trailing)
            }

            Spacer()

            // Status
            statusText
        }
    }

    @ViewBuilder
    private var statusText: some View {
        if game.status.isActive {
            HStack(spacing: 1) {
                LEDText(game.inningState.isTop ? "▲" : "▼", color: LEDColors.amber, size: .tiny, glow: false)
                LEDText("\(game.inning)", color: LEDColors.amber, size: .tiny, glow: false)
            }
        } else if game.status.isComplete {
            LEDText("F", color: LEDColors.amber, size: .tiny, glow: false)
        } else if let time = game.startTime {
            LEDText(formatCompactTime(time), color: LEDColors.amber, size: .tiny, glow: false)
        }
    }

    private func formatCompactTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm"
        return formatter.string(from: date)
    }
}

// MARK: - Previews

#Preview("Small Widget", as: .systemSmall) {
    ScoreboardWidget()
} timeline: {
    ScoreboardEntry.placeholder
}

#Preview("Medium Widget", as: .systemMedium) {
    ScoreboardWidget()
} timeline: {
    ScoreboardEntry.placeholder
}

#Preview("Large Widget", as: .systemLarge) {
    ScoreboardWidget()
} timeline: {
    ScoreboardEntry.placeholder
}
