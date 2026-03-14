import UserNotifications
import Foundation

class NotificationManager {
    static let shared = NotificationManager()
    private init() {}

    // MARK: - 알림 식별자
    private enum ID {
        static let studyEnd      = "study_end"
        static let breakEnd      = "break_end"
        static let dailyReminder = "daily_reminder"
    }

    // MARK: - 메시지 풀 (랜덤 선택용)

    // 1. 공부 40분 종료 알림 메시지
    private let studyEndMessages: [(title: String, body: String)] = [
        (
            title: "⛰️ 40분 완료!",
            body: "잠깐, 이 정도는 워밍업이었죠? 이제 쉬어도 돼요."
        ),
        (
            title: "⛰️ 공부 완료!",
            body: "40분 했네요. 예상보다 버텼는데요?"
        ),
        (
            title: "⛰️ 오 왔네요.",
            body: "40분을 채웠어요. 솔직히 중간에 딴짓할 줄 알았거든요."
        ),
        (
            title: "⛰️ 인정합니다.",
            body: "40분 집중 완료. 오늘은 좀 진지했네요. 10분 쉬세요."
        ),
        (
            title: "⛰️ 잠시 멈춰요.",
            body: "등산도 쉬어가면서 올라야 정상까지 가요. 10분 보상이에요."
        ),
        (
            title: "⛰️ 세상에.",
            body: "진짜 40분 다 했어요? 휴식은 의무예요. 어서 쉬세요."
        ),
    ]

    // 2. 휴식 종료 알림 메시지
    private let breakEndMessages: [(title: String, body: String)] = [
        (
            title: "🏕️ 10분 끝났어요.",
            body: "충분히 쉬었죠? 설마 더 쉬려는 건 아니죠?"
        ),
        (
            title: "🏕️ 슬슬 일어날 때요.",
            body: "휴식은 10분이었는데, 이미 그 이상인 것 같은데요?"
        ),
        (
            title: "🏕️ 쉼터는 여기까지예요.",
            body: "다시 배낭 메고 올라가야죠. 정상은 아직 멀었어요."
        ),
        (
            title: "🏕️ 산은 기다려주지 않아요.",
            body: "10분 휴식 끝! 내일의 당신이 고마워할 거예요."
        ),
        (
            title: "🏕️ 일어나세요.",
            body: "아직 정상 안 갔잖아요. 다시 시작할 준비됐죠?"
        ),
        (
            title: "🏕️ 이제 진짜로요.",
            body: "몸은 충분히 쉬었어요. 뇌도 이제 일해야 할 것 같은데요?"
        ),
    ]

    // 3. 예정된 공부 시간 알림 메시지
    private let dailyReminderMessages: [(title: String, body: String)] = [
        (
            title: "📚 공부 시간이에요.",
            body: "오늘 공부 안 하면 내일의 당신이 울어요."
        ),
        (
            title: "📚 아직 여기 있었어요?",
            body: "목표는 정상인데, 아직 출발도 안 했네요."
        ),
        (
            title: "📚 슬슬 시작해야 해요.",
            body: "오늘 공부 안 하면 내일 더 힘들어질 텐데요?"
        ),
        (
            title: "📚 등산 중인데요.",
            body: "갑자기 멈추실 건가요? 정상까지 아직 멀었어요."
        ),
        (
            title: "📚 기다리고 있었어요.",
            body: "매일 조금씩이 결국 정상이에요. 오늘도 출발해봐요."
        ),
        (
            title: "📚 오늘 할 일 있잖아요.",
            body: "공부요. 기억나죠? 어제도 미뤘던 것 같은데요."
        ),
        (
            title: "📚 지금이 딱 좋아요.",
            body: "나중에 하려다 결국 못 하는 거 알죠? 지금 시작해요."
        ),
    ]

    // MARK: - 랜덤 메시지 선택
    private func pick(from pool: [(title: String, body: String)]) -> (title: String, body: String) {
        pool.randomElement() ?? pool[0]
    }

    // MARK: - 권한 요청
    func requestPermission(completion: ((Bool) -> Void)? = nil) {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .sound, .badge]
        ) { granted, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("⚠️ 알림 권한 오류: \(error.localizedDescription)")
                }
                completion?(granted)
            }
        }
    }

    // MARK: - 1. 공부 40분 종료 알림
    func scheduleStudyEndNotification(after seconds: Int) {
        cancelNotification(id: ID.studyEnd)
        guard seconds > 0 else { return }

        let message = pick(from: studyEndMessages)
        schedule(
            id: ID.studyEnd,
            title: message.title,
            body: message.body,
            after: seconds
        )
    }

    // MARK: - 2. 휴식 종료 알림
    func scheduleBreakEndNotification(after seconds: Int) {
        cancelNotification(id: ID.breakEnd)
        guard seconds > 0 else { return }

        let message = pick(from: breakEndMessages)
        schedule(
            id: ID.breakEnd,
            title: message.title,
            body: message.body,
            after: seconds
        )
    }

    // MARK: - 3. 매일 반복 공부 알림
    func scheduleDailyStudyReminder(hour: Int, minute: Int) {
        cancelNotification(id: ID.dailyReminder)

        let message = pick(from: dailyReminderMessages)

        let content      = makeContent(title: message.title, body: message.body)
        var components   = DateComponents()
        components.hour  = hour
        components.minute = minute

        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        let request = UNNotificationRequest(identifier: ID.dailyReminder, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("⚠️ 매일 알림 등록 실패: \(error.localizedDescription)")
            }
        }
    }

    func cancelDailyReminder() {
        cancelNotification(id: ID.dailyReminder)
    }

    func cancelTimerNotifications() {
        cancelNotification(id: ID.studyEnd)
        cancelNotification(id: ID.breakEnd)
    }

    // MARK: - 내부 유틸리티

    // 시간 기반 알림 공통 생성
    private func schedule(id: String, title: String, body: String, after seconds: Int) {
        let content = makeContent(title: title, body: body)
        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: TimeInterval(seconds),
            repeats: false
        )
        let request = UNNotificationRequest(identifier: id, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("⚠️ 알림 등록 실패 [\(id)]: \(error.localizedDescription)")
            }
        }
    }

    private func makeContent(title: String, body: String) -> UNMutableNotificationContent {
        let content  = UNMutableNotificationContent()
        content.title = title
        content.body  = body
        content.sound = .default
        return content
    }

    private func cancelNotification(id: String) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: [id]
        )
    }
}
