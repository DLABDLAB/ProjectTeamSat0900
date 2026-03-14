// ============================================================
// TODO.swift — 다음 세션에서 이어서 작업할 항목
// ============================================================
//
// ✅ 완료된 파일
// ------------------------------------------------------------
// App/SceneDelegate.swift          → UIHostingController로 ContentView 연결
// Models/TimerMode.swift           → 공부/휴식 enum 정의
// ViewModels/TimerViewModel.swift  → 타이머 로직 + NotificationManager 연동
// Navigation/AppNavigator.swift    → 화면 전환 상태 관리
// Views/ContentView.swift          → 루트 뷰 (화면 라우팅)
// Views/HomeView.swift             → 홈 화면
// Components/VideoPlayerView.swift → AVPlayer 루프 재생
// Components/FaceAlertView.swift   → 얼굴 미감지 알림 오버레이
// Components/NotificationSettingsView.swift → 매일 알림 시간 설정
// Services/NotificationManager.swift → 알림 전송 (랜덤 메시지)
//
// ❌ 아직 생성하지 않은 파일
// ------------------------------------------------------------
// TODO: Services/FaceDetectionManager.swift 생성
//       - AVCaptureSession (전면 카메라)
//       - VNDetectFaceRectanglesRequest (Vision 얼굴 감지)
//       - 60초 미감지 시 showAlert = true
//
// TODO: Views/Timer/StudyView.swift 생성
//       - VideoBackgroundView(videoName: "hiking") 배경
//       - 원형 타이머 표시
//       - FaceDetectionManager 연동 (@StateObject)
//       - FaceAlertView 오버레이 (.overlay 또는 ZStack)
//       - #Preview 포함
//
// TODO: Views/Timer/BreakView.swift 생성
//       - VideoBackgroundView(videoName: "shelter") 배경
//       - 원형 타이머 표시
//       - 휴식 안내 메시지
//       - #Preview 포함
//
// TODO: Views/Timer/TimerView.swift 생성
//       - timerVM.mode에 따라 StudyView / BreakView 전환
//       - .animation(.easeInOut, value: timerVM.mode)
//       - #Preview 포함
//
// TODO: Views/Result/ResultView.swift 생성
//       - 총 공부 시간 표시 (timerVM.studyTimeString)
//       - 완료 세션 수 표시 (timerVM.completedStudySessions)
//       - 집중력 점수 (세션 수 기반)
//       - 홈으로 돌아가기 버튼 → timerVM.resetAll() + navigator.goToHome()
//       - #Preview 3가지 상태 포함 (0세션 / 1세션 / 3세션)
//
// ⚠️  Xcode에서 직접 해야 할 작업
// ------------------------------------------------------------
// TODO: 아래 파일들을 Xcode 프로젝트 네비게이터에 직접 추가 (Add Files to Target)
//       - 새로 만든 .swift 파일이 자동으로 인식되지 않을 수 있음
//
// TODO: Info.plist에 카메라 권한 키 추가
//       Key:   NSCameraUsageDescription
//       Value: "공부 중 집중 여부를 확인하기 위해 전면 카메라를 사용합니다."
//
// TODO: Resources 폴더에 영상 파일 추가
//       - hiking.mp4  (공부 화면 배경 영상)
//       - shelter.mp4 (휴식 화면 배경 영상)
//       Add to Target 체크 필수
// ============================================================
