import SwiftUI

struct ContentView: View {
    @StateObject private var navigator = AppNavigator()
    @StateObject private var timerVM  = TimerViewModel()

    var body: some View {
        Group {
            switch navigator.currentScreen {
            case .home:   HomeView()
            case .timer:  TimerView()
            case .result: ResultView()
            }
        }
        .environmentObject(navigator)
        .environmentObject(timerVM)
        .animation(.easeInOut(duration: 0.4), value: navigator.currentScreen)
    }
}

#Preview("앱 전체 흐름") {
    ContentView()
}
