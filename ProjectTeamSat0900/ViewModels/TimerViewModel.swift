import Foundation

class TimerViewModel: ObservableObject {

    @Published var mode: TimerMode = .study
    @Published var timeRemaining: Int = TimerMode.study.duration
    @Published var isRunning: Bool = false
    @Published var completedStudySessions: Int = 0
    @Published var totalStudySeconds: Int = 0

    private var timer: Timer?

    var timeString: String {
        let m = timeRemaining / 60
        let s = timeRemaining % 60
        return String(format: "%02d:%02d", m, s)
    }

    var progress: Double {
        let elapsed = Double(mode.duration - timeRemaining)
        return elapsed / Double(mode.duration)
    }

    var studyTimeString: String {
        let h = totalStudySeconds / 3600
        let m = (totalStudySeconds % 3600) / 60
        let s = totalStudySeconds % 60
        if h > 0 { return "\(h)시간 \(m)분" }
        if m > 0 { return "\(m)분 \(s)초" }
        return "\(s)초"
    }

    func start() {
        guard !isRunning else { return }
        isRunning = true

        scheduleNotificationForCurrentMode()

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if self.mode == .study { self.totalStudySeconds += 1 }
            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
            } else {
                self.switchMode()
            }
        }
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
        NotificationManager.shared.cancelTimerNotifications()
    }

    func toggleTimer() { isRunning ? pause() : start() }

    func reset() {
        pause()
        timeRemaining = mode.duration
    }

    func finish() { pause() }

    func resetAll() {
        pause()
        mode                   = .study
        timeRemaining          = TimerMode.study.duration
        completedStudySessions = 0
        totalStudySeconds      = 0
    }

    private func switchMode() {
        pause()
        if mode == .study {
            completedStudySessions += 1
            mode = .rest
        } else {
            mode = .study
        }
        timeRemaining = mode.duration
        start()
    }

    private func scheduleNotificationForCurrentMode() {
        switch mode {
        case .study: NotificationManager.shared.scheduleStudyEndNotification(after: timeRemaining)
        case .rest:  NotificationManager.shared.scheduleBreakEndNotification(after: timeRemaining)
        }
    }
}
