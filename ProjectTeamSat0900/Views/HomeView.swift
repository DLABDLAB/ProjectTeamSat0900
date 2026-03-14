import SwiftUI

struct HomeView: View {
    @EnvironmentObject var navigator: AppNavigator
    @EnvironmentObject var timerVM:   TimerViewModel

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.08, green: 0.22, blue: 0.10),
                         Color(red: 0.03, green: 0.08, blue: 0.04)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 28) {
                    Spacer().frame(height: 50)

                    // 타이틀
                    VStack(spacing: 14) {
                        Text("⛰️").font(.system(size: 80))
                        Text("등산 공부")
                            .font(.system(size: 42, weight: .bold))
                            .foregroundColor(.white)
                        Text("산을 오르듯, 한 걸음씩")
                            .font(.system(size: 16))
                            .foregroundColor(.white.opacity(0.6))
                    }

                    // 세션 정보 카드
                    VStack(spacing: 18) {
                        HomeInfoRow(icon: "📚", label: "집중 공부", value: "40분")
                        Divider().background(Color.white.opacity(0.15))
                        HomeInfoRow(icon: "☕️", label: "휴식",      value: "10분")
                    }
                    .padding(24)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(16)
                    .padding(.horizontal, 32)

                    // 알림 설정 섹션
                    VStack(alignment: .leading, spacing: 10) {
                        Text("🔔 알림 설정")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white.opacity(0.5))
                            .padding(.leading, 4)
                        NotificationSettingsView()
                    }
                    .padding(.horizontal, 32)

                    // 시작 버튼
                    Button {
                        timerVM.resetAll()
                        navigator.goToTimer()
                        timerVM.start()
                    } label: {
                        Text("등산 시작")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(Color(red: 0.15, green: 0.55, blue: 0.25))
                            .cornerRadius(16)
                            .shadow(color: Color.green.opacity(0.3), radius: 10)
                    }
                    .padding(.horizontal, 32)

                    Spacer().frame(height: 30)
                }
            }
        }
        .onAppear {
            NotificationManager.shared.requestPermission()
        }
    }
}

private struct HomeInfoRow: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(icon).font(.system(size: 22))
            Text(label).foregroundColor(.white.opacity(0.8))
            Spacer()
            Text(value)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
        }
    }
}

// MARK: - Preview

#Preview("홈 화면") {
    HomeView()
        .environmentObject(AppNavigator())
        .environmentObject(TimerViewModel())
}
