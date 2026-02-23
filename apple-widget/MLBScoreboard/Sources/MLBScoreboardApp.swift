import SwiftUI

@main
struct MLBScoreboardApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var games: [GameState] = GameState.sampleGames

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(games) { game in
                        LEDScoreboardView(game: game, size: .medium)
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("MLB Scoreboard")
            .preferredColorScheme(.dark)
        }
    }
}

#Preview {
    ContentView()
}
