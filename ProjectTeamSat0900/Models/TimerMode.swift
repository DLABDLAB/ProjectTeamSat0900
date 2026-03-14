import SwiftUI

enum TimerMode: Hashable {
    case study
    case rest

    var duration: Int {
        switch self {
        case .study: return 40 * 60
        case .rest:  return 10 * 60
        }
    }

    var videoName: String {
        switch self {
        case .study: return "hiking"
        case .rest:  return "shelter"
        }
    }

    var title: String {
        switch self {
        case .study: return "집중 공부"
        case .rest:  return "휴식"
        }
    }

    var emoji: String {
        switch self {
        case .study: return "⛰️"
        case .rest:  return "🏕️"
        }
    }

    var themeColor: Color {
        switch self {
        case .study: return Color(red: 0.15, green: 0.55, blue: 0.25)
        case .rest:  return Color(red: 0.75, green: 0.45, blue: 0.10)
        }
    }

    var gradientColors: [Color] {
        switch self {
        case .study: return [Color(red: 0.10, green: 0.30, blue: 0.14),
                             Color(red: 0.04, green: 0.14, blue: 0.06)]
        case .rest:  return [Color(red: 0.30, green: 0.18, blue: 0.05),
                             Color(red: 0.14, green: 0.08, blue: 0.02)]
        }
    }
}
