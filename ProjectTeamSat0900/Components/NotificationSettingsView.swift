import SwiftUI

struct NotificationSettingsView: View {
    @AppStorage("reminderEnabled") private var reminderEnabled = false
    @AppStorage("reminderHour")    private var reminderHour    = 9
    @AppStorage("reminderMinute")  private var reminderMinute  = 0

    private var reminderTime: Binding<Date> {
        Binding(
            get: {
                Calendar.current.date(
                    bySettingHour: reminderHour,
                    minute: reminderMinute,
                    second: 0,
                    of: Date()
                ) ?? Date()
            },
            set: { newDate in
                let components  = Calendar.current.dateComponents([.hour, .minute], from: newDate)
                reminderHour    = components.hour   ?? 9
                reminderMinute  = components.minute ?? 0
                if reminderEnabled {
                    NotificationManager.shared.scheduleDailyStudyReminder(
                        hour: reminderHour,
                        minute: reminderMinute
                    )
                }
            }
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("매일 공부 알림")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    Text("설정한 시간에 공부를 시작하도록 알려드려요")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.6))
                }
                Spacer()
                Toggle("", isOn: $reminderEnabled)
                    .labelsHidden()
                    .tint(Color(red: 0.15, green: 0.55, blue: 0.25))
                    .onChange(of: reminderEnabled) { enabled in
                        if enabled {
                            NotificationManager.shared.requestPermission { granted in
                                if granted {
                                    NotificationManager.shared.scheduleDailyStudyReminder(
                                        hour: reminderHour,
                                        minute: reminderMinute
                                    )
                                } else {
                                    reminderEnabled = false
                                }
                            }
                        } else {
                            NotificationManager.shared.cancelDailyReminder()
                        }
                    }
            }

            if reminderEnabled {
                HStack {
                    Text("알림 시간")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.8))
                    Spacer()
                    DatePicker("", selection: reminderTime, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                        .colorScheme(.dark)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(20)
        .background(Color.white.opacity(0.08))
        .cornerRadius(16)
        .animation(.easeInOut(duration: 0.25), value: reminderEnabled)
    }
}

// MARK: - Preview

#Preview("알림 설정 - OFF") {
    ZStack {
        Color(red: 0.08, green: 0.22, blue: 0.10).ignoresSafeArea()
        NotificationSettingsView()
            .padding(.horizontal, 32)
    }
}

#Preview("알림 설정 - ON") {
    ZStack {
        Color(red: 0.08, green: 0.22, blue: 0.10).ignoresSafeArea()
        NotificationSettingsView()
            .padding(.horizontal, 32)
            .onAppear {
                UserDefaults.standard.set(true, forKey: "reminderEnabled")
            }
    }
}
