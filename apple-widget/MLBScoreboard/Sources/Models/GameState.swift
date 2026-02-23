import Foundation

// MARK: - Game State Model

/// Represents the full state of a single MLB game, mirroring the Python Scoreboard class.
/// Used by both the widget timeline and the companion app.
struct GameState: Identifiable, Codable {
    let id: String // gamePk from MLB API
    let status: GameStatus

    // Teams
    let awayAbbrev: String
    let homeAbbrev: String
    let awayName: String
    let homeName: String
    let awayScore: Int
    let homeScore: Int
    let awayHits: Int
    let homeHits: Int
    let awayErrors: Int
    let homeErrors: Int
    let awayRecord: String? // "52-30"
    let homeRecord: String?

    // Live game state
    let inning: Int
    let inningState: InningState // top, bottom, middle, end
    let inningOrdinal: String // "1st", "2nd", etc.
    let outs: Int
    let balls: Int
    let strikes: Int

    // Bases: [1B, 2B, 3B]
    let runnersOn: [Bool]

    // At-bat info
    let pitcher: String
    let batter: String
    let lastPlayResult: String?

    // Pregame
    let startTime: Date?
    let awayProbablePitcher: String?
    let homeProbablePitcher: String?
    let tvBroadcast: String?

    // Postgame
    let winningPitcher: String?
    let losingPitcher: String?
    let savePitcher: String?

    let lastUpdated: Date
}

// MARK: - Enums

enum GameStatus: String, Codable {
    case pregame = "Preview"
    case warmup = "Warmup"
    case live = "Live"
    case final_ = "Final"
    case delayed = "Delayed"
    case postponed = "Postponed"
    case suspended = "Suspended"

    var isActive: Bool {
        self == .live || self == .warmup
    }

    var isComplete: Bool {
        self == .final_
    }

    var displayText: String {
        switch self {
        case .pregame: return "Preview"
        case .warmup: return "Warmup"
        case .live: return "Live"
        case .final_: return "Final"
        case .delayed: return "Delayed"
        case .postponed: return "Postponed"
        case .suspended: return "Suspended"
        }
    }
}

enum InningState: String, Codable {
    case top = "Top"
    case bottom = "Bottom"
    case middle = "Middle"
    case end = "End"

    var isTop: Bool { self == .top }
    var isBottom: Bool { self == .bottom }
    var isBreak: Bool { self == .middle || self == .end }
}

// MARK: - Sample Data for Previews

extension GameState {
    static let sampleLive = GameState(
        id: "717465",
        status: .live,
        awayAbbrev: "NYY",
        homeAbbrev: "BOS",
        awayName: "Yankees",
        homeName: "Red Sox",
        awayScore: 3,
        homeScore: 5,
        awayHits: 7,
        homeHits: 9,
        awayErrors: 0,
        homeErrors: 1,
        awayRecord: "52-30",
        homeRecord: "48-34",
        inning: 7,
        inningState: .bottom,
        inningOrdinal: "7th",
        outs: 1,
        balls: 2,
        strikes: 1,
        runnersOn: [true, false, true],
        pitcher: "C. Sale",
        batter: "A. Judge",
        lastPlayResult: nil,
        startTime: nil,
        awayProbablePitcher: nil,
        homeProbablePitcher: nil,
        tvBroadcast: nil,
        winningPitcher: nil,
        losingPitcher: nil,
        savePitcher: nil,
        lastUpdated: Date()
    )

    static let samplePregame = GameState(
        id: "717466",
        status: .pregame,
        awayAbbrev: "LAD",
        homeAbbrev: "SF",
        awayName: "Dodgers",
        homeName: "Giants",
        awayScore: 0,
        homeScore: 0,
        awayHits: 0,
        homeHits: 0,
        awayErrors: 0,
        homeErrors: 0,
        awayRecord: "55-27",
        homeRecord: "40-42",
        inning: 0,
        inningState: .top,
        inningOrdinal: "",
        outs: 0,
        balls: 0,
        strikes: 0,
        runnersOn: [false, false, false],
        pitcher: "",
        batter: "",
        lastPlayResult: nil,
        startTime: Calendar.current.date(bySettingHour: 19, minute: 10, second: 0, of: Date()),
        awayProbablePitcher: "Y. Yamamoto (8-2, 2.94)",
        homeProbablePitcher: "L. Webb (7-6, 3.12)",
        tvBroadcast: "ESPN",
        winningPitcher: nil,
        losingPitcher: nil,
        savePitcher: nil,
        lastUpdated: Date()
    )

    static let sampleFinal = GameState(
        id: "717467",
        status: .final_,
        awayAbbrev: "STL",
        homeAbbrev: "CHC",
        awayName: "Cardinals",
        homeName: "Cubs",
        awayScore: 2,
        homeScore: 6,
        awayHits: 5,
        homeHits: 11,
        awayErrors: 1,
        homeErrors: 0,
        awayRecord: "38-44",
        homeRecord: "42-40",
        inning: 9,
        inningState: .end,
        inningOrdinal: "9th",
        outs: 3,
        balls: 0,
        strikes: 0,
        runnersOn: [false, false, false],
        pitcher: "",
        batter: "",
        lastPlayResult: nil,
        startTime: nil,
        awayProbablePitcher: nil,
        homeProbablePitcher: nil,
        tvBroadcast: nil,
        winningPitcher: "J. Steele (8-3)",
        losingPitcher: "S. Matz (3-7)",
        savePitcher: nil,
        lastUpdated: Date()
    )

    static let sampleHomeRun = GameState(
        id: "717468",
        status: .live,
        awayAbbrev: "PHI",
        homeAbbrev: "ATL",
        awayName: "Phillies",
        homeName: "Braves",
        awayScore: 4,
        homeScore: 2,
        awayHits: 8,
        homeHits: 5,
        awayErrors: 0,
        homeErrors: 0,
        awayRecord: "53-29",
        homeRecord: "46-36",
        inning: 5,
        inningState: .top,
        inningOrdinal: "5th",
        outs: 2,
        balls: 0,
        strikes: 0,
        runnersOn: [false, false, false],
        pitcher: "C. Morton",
        batter: "K. Schwarber",
        lastPlayResult: "home_run",
        startTime: nil,
        awayProbablePitcher: nil,
        homeProbablePitcher: nil,
        tvBroadcast: nil,
        winningPitcher: nil,
        losingPitcher: nil,
        savePitcher: nil,
        lastUpdated: Date()
    )

    static let sampleGames: [GameState] = [
        .sampleLive,
        .samplePregame,
        .sampleFinal,
        .sampleHomeRun,
    ]
}
