import Foundation

// MARK: - MLB Stats API Client

/// Fetches live game data from MLB's public StatsAPI, the same source as the Python scoreboard.
/// Base URL: https://statsapi.mlb.com/api/v1
actor MLBStatsAPI {
    static let shared = MLBStatsAPI()
    private let baseURL = "https://statsapi.mlb.com/api/v1"
    private let session: URLSession

    init() {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 10
        config.waitsForConnectivity = true
        self.session = URLSession(configuration: config)
    }

    // MARK: - Schedule (today's games)

    /// Fetch all games for a given date. Default: today.
    func fetchSchedule(date: Date = Date()) -> async throws -> [GameState] {
        let dateStr = Self.dateFormatter.string(from: date)
        let url = URL(string: "\(baseURL)/schedule?sportId=1&date=\(dateStr)&hydrate=linescore,probablePitcher,decisions,broadcasts")!

        let (data, _) = try await session.data(from: url)
        let schedule = try JSONDecoder().decode(ScheduleResponse.self, from: data)

        return schedule.dates.first?.games.compactMap { parseGame($0) } ?? []
    }

    // MARK: - Live game feed (detailed single game)

    /// Fetch detailed live data for a single game
    func fetchLiveGame(gamePk: String) -> async throws -> GameState? {
        let url = URL(string: "\(baseURL).1/game/\(gamePk)/feed/live")!
        let (data, _) = try await session.data(from: url)
        let feed = try JSONDecoder().decode(LiveFeedResponse.self, from: data)
        return parseLiveFeed(feed, gamePk: gamePk)
    }

    // MARK: - Parsing

    private func parseGame(_ game: ScheduleGame) -> GameState {
        let status = mapStatus(game.status.detailedState)
        let linescore = game.linescore

        let inningNum = linescore?.currentInning ?? 0
        let inningState = mapInningState(linescore?.inningState)
        let inningOrdinal = linescore?.currentInningOrdinal ?? ""

        // Runners on base
        let offense = linescore?.offense
        let runners: [Bool] = [
            offense?.first != nil,
            offense?.second != nil,
            offense?.third != nil,
        ]

        let startTime: Date? = ISO8601DateFormatter().date(from: game.gameDate)

        // Broadcasts
        let tvBroadcast = game.broadcasts?
            .filter { $0.type == "TV" && $0.language == "en" }
            .compactMap { $0.name }
            .first

        // Decisions (W/L/S)
        let decisions = game.decisions

        return GameState(
            id: String(game.gamePk),
            status: status,
            awayAbbrev: game.teams.away.team.abbreviation ?? "???",
            homeAbbrev: game.teams.home.team.abbreviation ?? "???",
            awayName: game.teams.away.team.teamName ?? "Away",
            homeName: game.teams.home.team.teamName ?? "Home",
            awayScore: linescore?.teams?.away?.runs ?? 0,
            homeScore: linescore?.teams?.home?.runs ?? 0,
            awayHits: linescore?.teams?.away?.hits ?? 0,
            homeHits: linescore?.teams?.home?.hits ?? 0,
            awayErrors: linescore?.teams?.away?.errors ?? 0,
            homeErrors: linescore?.teams?.home?.errors ?? 0,
            awayRecord: formatRecord(game.teams.away),
            homeRecord: formatRecord(game.teams.home),
            inning: inningNum,
            inningState: inningState,
            inningOrdinal: inningOrdinal,
            outs: linescore?.outs ?? 0,
            balls: linescore?.balls ?? 0,
            strikes: linescore?.strikes ?? 0,
            runnersOn: runners,
            pitcher: linescore?.defense?.pitcher?.fullName ?? "",
            batter: linescore?.offense?.batter?.fullName ?? "",
            lastPlayResult: nil,
            startTime: startTime,
            awayProbablePitcher: formatProbable(game.teams.away.probablePitcher),
            homeProbablePitcher: formatProbable(game.teams.home.probablePitcher),
            tvBroadcast: tvBroadcast,
            winningPitcher: formatDecisionPitcher(decisions?.winner),
            losingPitcher: formatDecisionPitcher(decisions?.loser),
            savePitcher: formatDecisionPitcher(decisions?.save),
            lastUpdated: Date()
        )
    }

    private func parseLiveFeed(_ feed: LiveFeedResponse, gamePk: String) -> GameState? {
        // Simplified — the schedule endpoint gives us most of what we need.
        // This would be used for more granular live updates (play-by-play).
        return nil
    }

    // MARK: - Helpers

    private func mapStatus(_ state: String) -> GameStatus {
        switch state.lowercased() {
        case let s where s.contains("progress"), let s where s.contains("live"):
            return .live
        case let s where s.contains("final"):
            return .final_
        case let s where s.contains("warmup"):
            return .warmup
        case let s where s.contains("delay"):
            return .delayed
        case let s where s.contains("postpone"):
            return .postponed
        case let s where s.contains("suspend"):
            return .suspended
        default:
            return .pregame
        }
    }

    private func mapInningState(_ state: String?) -> InningState {
        switch state?.lowercased() {
        case "top": return .top
        case "bottom": return .bottom
        case "middle": return .middle
        case "end": return .end
        default: return .top
        }
    }

    private func formatRecord(_ team: ScheduleTeamInfo) -> String? {
        guard let wins = team.leagueRecord?.wins,
              let losses = team.leagueRecord?.losses else { return nil }
        return "\(wins)-\(losses)"
    }

    private func formatProbable(_ pitcher: ProbablePitcher?) -> String? {
        guard let pitcher else { return nil }
        let name = pitcher.fullName ?? "TBD"
        if let wins = pitcher.stats?.first?.wins, let losses = pitcher.stats?.first?.losses,
           let era = pitcher.stats?.first?.era {
            return "\(name) (\(wins)-\(losses), \(era))"
        }
        return name
    }

    private func formatDecisionPitcher(_ pitcher: DecisionPitcher?) -> String? {
        guard let pitcher else { return nil }
        return pitcher.fullName
    }

    private static let dateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd"
        return df
    }()
}

// MARK: - API Response Types

struct ScheduleResponse: Codable {
    let dates: [ScheduleDate]
}

struct ScheduleDate: Codable {
    let games: [ScheduleGame]
}

struct ScheduleGame: Codable {
    let gamePk: Int
    let gameDate: String
    let status: ScheduleStatus
    let teams: ScheduleTeams
    let linescore: Linescore?
    let decisions: Decisions?
    let broadcasts: [Broadcast]?
}

struct ScheduleStatus: Codable {
    let detailedState: String
}

struct ScheduleTeams: Codable {
    let away: ScheduleTeamInfo
    let home: ScheduleTeamInfo
}

struct ScheduleTeamInfo: Codable {
    let team: TeamInfo
    let leagueRecord: LeagueRecord?
    let probablePitcher: ProbablePitcher?
}

struct TeamInfo: Codable {
    let abbreviation: String?
    let teamName: String?
}

struct LeagueRecord: Codable {
    let wins: Int?
    let losses: Int?
}

struct ProbablePitcher: Codable {
    let fullName: String?
    let stats: [PitcherStats]?
}

struct PitcherStats: Codable {
    let wins: Int?
    let losses: Int?
    let era: String?
}

struct Linescore: Codable {
    let currentInning: Int?
    let currentInningOrdinal: String?
    let inningState: String?
    let outs: Int?
    let balls: Int?
    let strikes: Int?
    let teams: LinescoreTeams?
    let offense: LinescoreOffense?
    let defense: LinescoreDefense?
}

struct LinescoreTeams: Codable {
    let away: LinescoreTeamStats?
    let home: LinescoreTeamStats?
}

struct LinescoreTeamStats: Codable {
    let runs: Int?
    let hits: Int?
    let errors: Int?
}

struct LinescoreOffense: Codable {
    let batter: PlayerName?
    let first: PlayerName?
    let second: PlayerName?
    let third: PlayerName?
}

struct LinescoreDefense: Codable {
    let pitcher: PlayerName?
}

struct PlayerName: Codable {
    let fullName: String?
}

struct Decisions: Codable {
    let winner: DecisionPitcher?
    let loser: DecisionPitcher?
    let save: DecisionPitcher?
}

struct DecisionPitcher: Codable {
    let fullName: String?
}

struct Broadcast: Codable {
    let type: String?
    let name: String?
    let language: String?
}

struct LiveFeedResponse: Codable {
    // Placeholder for detailed live game feed parsing
    let gamePk: Int?
}
