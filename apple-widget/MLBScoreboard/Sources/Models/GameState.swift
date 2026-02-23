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
// All sample data uses real MLB results from the 2025 season and 2026 Spring Training.

extension GameState {

    // MARK: Live — 2025 AL Wild Card Game 2: NYY 4, BOS 3 (simulated mid-game state)
    static let sampleLive = GameState(
        id: "746553",
        status: .live,
        awayAbbrev: "NYY",
        homeAbbrev: "BOS",
        awayName: "Yankees",
        homeName: "Red Sox",
        awayScore: 4,
        homeScore: 3,
        awayHits: 10,
        homeHits: 6,
        awayErrors: 1,
        homeErrors: 0,
        awayRecord: "94-68",
        homeRecord: "87-75",
        inning: 7,
        inningState: .bottom,
        inningOrdinal: "7th",
        outs: 1,
        balls: 2,
        strikes: 1,
        runnersOn: [true, false, true],
        pitcher: "C. Rodón",
        batter: "R. Devers",
        lastPlayResult: nil,
        startTime: nil,
        awayProbablePitcher: nil,
        homeProbablePitcher: nil,
        tvBroadcast: "ESPN",
        winningPitcher: nil,
        losingPitcher: nil,
        savePitcher: nil,
        lastUpdated: Date()
    )

    // MARK: Pregame — 2026 Spring Training: NYM @ TOR, Feb 23, 6:07 PM
    static let samplePregame = GameState(
        id: "799001",
        status: .pregame,
        awayAbbrev: "NYM",
        homeAbbrev: "TOR",
        awayName: "Mets",
        homeName: "Blue Jays",
        awayScore: 0,
        homeScore: 0,
        awayHits: 0,
        homeHits: 0,
        awayErrors: 0,
        homeErrors: 0,
        awayRecord: nil,
        homeRecord: nil,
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
        startTime: Calendar.current.date(bySettingHour: 18, minute: 7, second: 0, of: Date()),
        awayProbablePitcher: "C. Holmes (R)",
        homeProbablePitcher: "J. Berríos (R)",
        tvBroadcast: "ESPN",
        winningPitcher: nil,
        losingPitcher: nil,
        savePitcher: nil,
        lastUpdated: Date()
    )

    // MARK: Final — 2025 NL Wild Card Game 2: SD 3, CHC 0
    static let sampleFinal = GameState(
        id: "746549",
        status: .final_,
        awayAbbrev: "SD",
        homeAbbrev: "CHC",
        awayName: "Padres",
        homeName: "Cubs",
        awayScore: 3,
        homeScore: 0,
        awayHits: 7,
        homeHits: 4,
        awayErrors: 0,
        homeErrors: 0,
        awayRecord: "93-69",
        homeRecord: "83-79",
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
        winningPitcher: "A. Morejon",
        losingPitcher: "A. Kittredge",
        savePitcher: "R. Suarez",
        lastUpdated: Date()
    )

    // MARK: Home Run — 2025 NL Wild Card: LAD 8, CIN 4 (Yamamoto HR moment)
    static let sampleHomeRun = GameState(
        id: "746555",
        status: .live,
        awayAbbrev: "LAD",
        homeAbbrev: "CIN",
        awayName: "Dodgers",
        homeName: "Reds",
        awayScore: 8,
        homeScore: 4,
        awayHits: 13,
        homeHits: 6,
        awayErrors: 3,
        homeErrors: 1,
        awayRecord: "98-64",
        homeRecord: "82-80",
        inning: 5,
        inningState: .top,
        inningOrdinal: "5th",
        outs: 2,
        balls: 0,
        strikes: 0,
        runnersOn: [false, false, false],
        pitcher: "Z. Littell",
        batter: "F. Freeman",
        lastPlayResult: "home_run",
        startTime: nil,
        awayProbablePitcher: nil,
        homeProbablePitcher: nil,
        tvBroadcast: "TBS",
        winningPitcher: nil,
        losingPitcher: nil,
        savePitcher: nil,
        lastUpdated: Date()
    )

    // MARK: Extra Innings Final — Sep 28, 2025: PHI 2, MIN 1 (F/10)
    static let sampleExtraInnings = GameState(
        id: "745803",
        status: .final_,
        awayAbbrev: "MIN",
        homeAbbrev: "PHI",
        awayName: "Twins",
        homeName: "Phillies",
        awayScore: 1,
        homeScore: 2,
        awayHits: 5,
        homeHits: 3,
        awayErrors: 0,
        homeErrors: 0,
        awayRecord: "82-80",
        homeRecord: "95-67",
        inning: 10,
        inningState: .end,
        inningOrdinal: "10th",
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
        winningPitcher: "O. Kerkering",
        losingPitcher: "C. Laweryson",
        savePitcher: nil,
        lastUpdated: Date()
    )

    // MARK: Blowout — Sep 28, 2025: TOR 13, TB 4
    static let sampleBlowout = GameState(
        id: "745810",
        status: .final_,
        awayAbbrev: "TOR",
        homeAbbrev: "TB",
        awayName: "Blue Jays",
        homeName: "Rays",
        awayScore: 13,
        homeScore: 4,
        awayHits: 15,
        homeHits: 9,
        awayErrors: 0,
        homeErrors: 0,
        awayRecord: "74-88",
        homeRecord: "80-82",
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
        winningPitcher: "M. Fluharty",
        losingPitcher: "I. Seymour",
        savePitcher: nil,
        lastUpdated: Date()
    )

    // MARK: Spring Training Pregame — Feb 23, 2026: MIN @ DET, 6:05 PM
    static let sampleSpringTraining = GameState(
        id: "799002",
        status: .pregame,
        awayAbbrev: "MIN",
        homeAbbrev: "DET",
        awayName: "Twins",
        homeName: "Tigers",
        awayScore: 0,
        homeScore: 0,
        awayHits: 0,
        homeHits: 0,
        awayErrors: 0,
        homeErrors: 0,
        awayRecord: nil,
        homeRecord: nil,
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
        startTime: Calendar.current.date(bySettingHour: 18, minute: 5, second: 0, of: Date()),
        awayProbablePitcher: "M. Abel (R)",
        homeProbablePitcher: "T. Skubal (L)",
        tvBroadcast: nil,
        winningPitcher: nil,
        losingPitcher: nil,
        savePitcher: nil,
        lastUpdated: Date()
    )

    // MARK: Shutout — Sep 28, 2025: CWS 8, WSH 0
    static let sampleShutout = GameState(
        id: "745820",
        status: .final_,
        awayAbbrev: "CWS",
        homeAbbrev: "WSH",
        awayName: "White Sox",
        homeName: "Nationals",
        awayScore: 8,
        homeScore: 0,
        awayHits: 10,
        homeHits: 1,
        awayErrors: 0,
        homeErrors: 0,
        awayRecord: "41-121",
        homeRecord: "71-91",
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
        winningPitcher: "S. Smith",
        losingPitcher: "B. Lord",
        savePitcher: nil,
        lastUpdated: Date()
    )

    static let sampleGames: [GameState] = [
        .sampleLive,
        .samplePregame,
        .sampleFinal,
        .sampleHomeRun,
        .sampleExtraInnings,
        .sampleBlowout,
        .sampleSpringTraining,
        .sampleShutout,
    ]
}
