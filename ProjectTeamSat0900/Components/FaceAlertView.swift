import SwiftUI

struct FaceAlertView: View {
    let message: String
    let onDismiss: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.55)
                .ignoresSafeArea()
                .onTapGesture { onDismiss() }

            VStack(spacing: 20) {
                Text("🧐").font(.system(size: 52))

                Text(message)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 8)

                HStack(spacing: 6) {
                    Circle().fill(Color.red).frame(width: 8, height: 8)
                    Text("60초간 얼굴 미감지")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.6))
                }

                Button { onDismiss() } label: {
                    Text("네, 돌아왔어요 👋")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color(red: 0.15, green: 0.55, blue: 0.25))
                        .cornerRadius(14)
                }
            }
            .padding(28)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.12, green: 0.12, blue: 0.14))
                    .shadow(color: .black.opacity(0.4), radius: 20)
            )
            .padding(.horizontal, 36)
            .transition(.scale(scale: 0.85).combined(with: .opacity))
        }
    }
}

// MARK: - Preview

#Preview("얼굴 감지 알림 - 메시지 1") {
    ZStack {
        Color(red: 0.10, green: 0.30, blue: 0.14).ignoresSafeArea()
        FaceAlertView(
            message: "딴짓을 하면 목표에 도달할 수 없어요."
        ) {}
    }
}

#Preview("얼굴 감지 알림 - 메시지 2") {
    ZStack {
        Color(red: 0.10, green: 0.30, blue: 0.14).ignoresSafeArea()
        FaceAlertView(
            message: "1분째 사라지셨는데요. 설마 포기하신 건 아니죠?"
        ) {}
    }
}
