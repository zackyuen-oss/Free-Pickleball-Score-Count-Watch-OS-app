import SwiftUI
import AVFoundation

struct GameState {
    var serving: Int = 0
    var scores: [Int] = [0, 0]
    var server: Int = 2
    var finished: Bool = false
}

struct ContentView: View {
    @State private var state = GameState()
    @State private var history: [GameState] = []
    private let synthesizer = AVSpeechSynthesizer()

    var body: some View {
        NavigationStack {
            VStack(spacing: 4) {
                Text(state.finished ? "T\(winner + 1) wins \(scoreText)" : scoreText)
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)

                HStack(spacing: 4) {
                    Button(action: pointWon) {
                        Text("Score")
                            .font(.headline)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    .tint(.green)

                    Button(action: faultMade) {
                        Text("Miss")
                            .font(.headline)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    .tint(.orange)
                }
                .disabled(state.finished)
            }
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Button("Undo") { undo() }
                        .disabled(history.isEmpty)
                }
                ToolbarItem(placement: .bottomBar) {
                    Button("New") { reset() }
                }
            }
        }
    }

    var scoreText: String {
        let s = state.serving
        return "\(state.scores[s])-\(state.scores[1 - s])-\(state.server)"
    }

    var spokenText: String {
        let s = state.serving
        return "\(state.scores[s]), \(state.scores[1 - s]), \(state.server)"
    }

    var winner: Int {
        state.scores[0] > state.scores[1] ? 0 : 1
    }

    func speak(_ text: String) {
        synthesizer.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.rate = 0.5
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synthesizer.speak(utterance)
    }

    func pointWon() {
        history.append(state)
        state.scores[state.serving] += 1
        checkWin()
        if state.finished {
            speak("Game over. Team \(winner + 1) wins. \(spokenText)")
        } else {
            speak(spokenText)
        }
    }

    func faultMade() {
        history.append(state)
        if state.server == 1 {
            state.server = 2
        } else {
            state.serving = 1 - state.serving
            state.server = 1
        }
        speak(spokenText)
    }

    func checkWin() {
        let a = state.scores[0]
        let b = state.scores[1]
        if (a >= 11 || b >= 11) && abs(a - b) >= 2 {
            state.finished = true
        }
    }

    func undo() {
        if let last = history.popLast() {
            state = last
            speak(spokenText)
        }
    }

    func reset() {
        history = []
        state = GameState()
        speak("New game. \(spokenText)")
    }
}

#Preview {
    ContentView()
}
