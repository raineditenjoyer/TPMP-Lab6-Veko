import SwiftUI

@main
struct SwiftUITutorialApp: App {
    var body: some Scene {
        WindowGroup {
            BullseyeContentView()
        }
    }
}

struct BullseyeContentView: View {
    @State private var target: Int = Int.random(in: 1...100)
    @State private var current: Double = 50
    @State private var scoreSummary: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text(String(localized: "move_slider"))
                    .multilineTextAlignment(.center)
                Text("\(target)")
                    .font(.largeTitle.bold())
                Slider(value: $current, in: 1...100, step: 1)
                Text(String(format: "%.0f", current))
                    .font(.title2.monospacedDigit())
                Button(String(localized: "check")) {
                    scoreSummary = makeSummary()
                }
                .buttonStyle(.borderedProminent)
                if !scoreSummary.isEmpty {
                    Text(scoreSummary)
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                }
                Spacer()
            }
            .padding()
            .navigationTitle(String(localized: "title_bullseye"))
        }
    }

    private func makeSummary() -> String {
        let guess = Int(current.rounded())
        let diff = abs(guess - target)
        let points = max(0, 100 - diff)
        let fmt = String(localized: "result_format")
        return String(format: fmt, guess, points)
    }
}

struct BullseyeContentView_Previews: PreviewProvider {
    static var previews: some View {
        BullseyeContentView()
    }
}
