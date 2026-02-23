import ActivityKit
import SwiftUI
import WidgetKit

// MARK: - Live Activity for Real-Time Game Tracking

/// ActivityKit Live Activity that shows live game updates on the lock screen
/// and Dynamic Island. This is the real-time counterpart to the widget —
/// while widgets update every ~5 min, Live Activities can push updates instantly.

struct GameActivityAttributes: ActivityAttributes {
    /// Static data that doesn't change during the activity
    struct ContentState: Codable, Hashable {
        let awayScore: Int
        let homeScore: Int
        let inning: Int
        let inningState: String // "Top", "Bottom", "Middle", "End"
        let outs: Int
        let balls: Int
        let strikes: Int
        let runnersOn: [Bool]
        let pitcher: String
        let batter: String
        let lastPlayResult: String?
        let gameStatus: String // "Live", "Final"

        var inningStateEnum: InningState {
            InningState(rawValue: inningState) ?? .top
        }

        var isActive: Bool { gameStatus == "Live" || gameStatus == "Warmup" }
        var isComplete: Bool { gameStatus == "Final" }
    }

    // Fixed attributes
    let gameId: String
    let awayAbbrev: String
    let homeAbbrev: String
    let awayName: String
    let homeName: String
}

// MARK: - Live Activity UI

struct GameLiveActivity: Widget {
    let kind: String = "MLBGameLiveActivity"

    var body: some WidgetConfiguration {
        ActivityConfiguration(for: GameActivityAttributes.self) { context in
            // Lock Screen / Banner presentation
            lockScreenView(context: context)
                .activityBackgroundTint(LEDColors.background)
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded Dynamic Island
                DynamicIslandExpandedRegion(.leading) {
                    expandedLeading(context: context)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    expandedTrailing(context: context)
                }
                DynamicIslandExpandedRegion(.center) {
                    expandedCenter(context: context)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    expandedBottom(context: context)
                }
            } compactLeading: {
                // Compact leading (left pill)
                compactLeading(context: context)
            } compactTrailing: {
                // Compact trailing (right pill)
                compactTrailing(context: context)
            } minimal: {
                // Minimal (when competing with other activities)
                minimalView(context: context)
            }
        }
    }

    // MARK: - Lock Screen View

    private func lockScreenView(context: ActivityViewContext<GameActivityAttributes>) -> some View {
        let attrs = context.attributes
        let state = context.state

        return HStack(spacing: 12) {
            // Away team
            VStack(spacing: 2) {
                LEDText(attrs.awayAbbrev, color: teamColor(attrs.awayAbbrev), size: .medium)
                LEDText("\(state.awayScore)", color: LEDColors.amber, size: .xlarge)
            }

            // Game state center
            VStack(spacing: 4) {
                if state.isActive {
                    InningView(number: state.inning, state: state.inningStateEnum)
                    BasesView(runnersOn: state.runnersOn, size: 18)
                    OutsView(count: state.outs)
                } else if state.isComplete {
                    LEDText("FINAL", color: LEDColors.amber, size: .small)
                }
            }

            // Home team
            VStack(spacing: 2) {
                LEDText(attrs.homeAbbrev, color: teamColor(attrs.homeAbbrev), size: .medium)
                LEDText("\(state.homeScore)", color: LEDColors.amber, size: .xlarge)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    // MARK: - Dynamic Island: Expanded

    private func expandedLeading(context: ActivityViewContext<GameActivityAttributes>) -> some View {
        HStack(spacing: 4) {
            LEDText(context.attributes.awayAbbrev, color: .white, size: .small)
            LEDText("\(context.state.awayScore)", color: LEDColors.amber, size: .medium)
        }
    }

    private func expandedTrailing(context: ActivityViewContext<GameActivityAttributes>) -> some View {
        HStack(spacing: 4) {
            LEDText(context.attributes.homeAbbrev, color: .white, size: .small)
            LEDText("\(context.state.homeScore)", color: LEDColors.amber, size: .medium)
        }
    }

    private func expandedCenter(context: ActivityViewContext<GameActivityAttributes>) -> some View {
        let state = context.state
        return HStack(spacing: 8) {
            if state.isActive {
                InningView(number: state.inning, state: state.inningStateEnum)
                BasesView(runnersOn: state.runnersOn, size: 14)
            } else {
                LEDText("FINAL", color: LEDColors.amber, size: .small)
            }
        }
    }

    private func expandedBottom(context: ActivityViewContext<GameActivityAttributes>) -> some View {
        let state = context.state
        return HStack {
            if state.isActive {
                HStack(spacing: 8) {
                    CountView(balls: state.balls, strikes: state.strikes)
                    OutsView(count: state.outs)
                }
                Spacer()
                if let result = state.lastPlayResult, !result.isEmpty {
                    LEDText(result.replacingOccurrences(of: "_", with: " ").uppercased(),
                           color: LEDColors.amber, size: .tiny)
                } else {
                    LEDText("AB: \(state.batter)", color: LEDColors.amber, size: .tiny)
                }
            }
        }
    }

    // MARK: - Dynamic Island: Compact

    private func compactLeading(context: ActivityViewContext<GameActivityAttributes>) -> some View {
        HStack(spacing: 2) {
            Text(context.attributes.awayAbbrev)
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(teamColor(context.attributes.awayAbbrev))
            Text("\(context.state.awayScore)")
                .font(.system(size: 13, weight: .heavy, design: .monospaced))
                .foregroundColor(LEDColors.amber)
        }
    }

    private func compactTrailing(context: ActivityViewContext<GameActivityAttributes>) -> some View {
        HStack(spacing: 2) {
            Text("\(context.state.homeScore)")
                .font(.system(size: 13, weight: .heavy, design: .monospaced))
                .foregroundColor(LEDColors.amber)
            Text(context.attributes.homeAbbrev)
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(teamColor(context.attributes.homeAbbrev))
        }
    }

    // MARK: - Dynamic Island: Minimal

    private func minimalView(context: ActivityViewContext<GameActivityAttributes>) -> some View {
        VStack(spacing: 0) {
            Text("\(context.state.awayScore)")
                .font(.system(size: 10, weight: .heavy, design: .monospaced))
            Text("\(context.state.homeScore)")
                .font(.system(size: 10, weight: .heavy, design: .monospaced))
        }
        .foregroundColor(LEDColors.amber)
    }

    // MARK: - Helper

    private func teamColor(_ abbrev: String) -> Color {
        TeamData.team(for: abbrev).textColor
    }
}

// MARK: - Live Activity Manager

/// Helper to start, update, and end Live Activities for game tracking
@available(iOS 16.2, *)
enum GameActivityManager {

    /// Start tracking a live game
    static func startTracking(game: GameState) throws -> Activity<GameActivityAttributes>? {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return nil }

        let attributes = GameActivityAttributes(
            gameId: game.id,
            awayAbbrev: game.awayAbbrev,
            homeAbbrev: game.homeAbbrev,
            awayName: game.awayName,
            homeName: game.homeName
        )

        let state = contentState(from: game)
        let content = ActivityContent(state: state, staleDate: Date().addingTimeInterval(120))

        return try Activity.request(
            attributes: attributes,
            content: content,
            pushType: nil // Use .token for push-based updates
        )
    }

    /// Update an existing Live Activity with new game data
    static func update(activity: Activity<GameActivityAttributes>, game: GameState) async {
        let state = contentState(from: game)
        let content = ActivityContent(state: state, staleDate: Date().addingTimeInterval(120))
        await activity.update(content)
    }

    /// End the Live Activity when the game is over
    static func endActivity(_ activity: Activity<GameActivityAttributes>, game: GameState) async {
        let state = contentState(from: game)
        let content = ActivityContent(state: state, staleDate: nil)
        await activity.end(content, dismissalPolicy: .after(Date().addingTimeInterval(3600)))
    }

    private static func contentState(from game: GameState) -> GameActivityAttributes.ContentState {
        GameActivityAttributes.ContentState(
            awayScore: game.awayScore,
            homeScore: game.homeScore,
            inning: game.inning,
            inningState: game.inningState.rawValue,
            outs: game.outs,
            balls: game.balls,
            strikes: game.strikes,
            runnersOn: game.runnersOn,
            pitcher: game.pitcher,
            batter: game.batter,
            lastPlayResult: game.lastPlayResult,
            gameStatus: game.status.displayText
        )
    }
}
