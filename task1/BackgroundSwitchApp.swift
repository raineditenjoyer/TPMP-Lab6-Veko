import SwiftUI

@main
struct BackgroundSwitchApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var isBg1 = false

    var body: some View {
        ZStack {
            backgroundLayer
                .ignoresSafeArea()
            VStack(spacing: 24) {
                Text("BackgroundSwitch")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .shadow(radius: 2)
                Text(switchIndicatorText)
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .shadow(radius: 2)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                Toggle(isOn: $isBg1) {
                    Text(LocalizedStringKey("switch_label"))
                }
                .tint(.orange)
                .padding()
                .background(.thinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding()
        }
        .onAppear {
            isBg1 = false
        }
    }

    private var backgroundLayer: some View {
        Group {
            if isBg1 {
                Image("bg1")
                    .resizable()
                    .scaledToFill()
            } else {
                Image("bg2")
                    .resizable()
                    .scaledToFill()
            }
        }
    }

    private var switchIndicatorText: String {
        if isBg1 {
            return String(localized: "indicator_bg1")
        }
        return String(localized: "indicator_bg2")
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
