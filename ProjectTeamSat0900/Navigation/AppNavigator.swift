import Foundation

enum AppScreen {
    case home
    case timer
    case result
}

class AppNavigator: ObservableObject {
    @Published var currentScreen: AppScreen = .home

    func goToTimer()  { currentScreen = .timer  }
    func goToResult() { currentScreen = .result }
    func goToHome()   { currentScreen = .home   }
}
