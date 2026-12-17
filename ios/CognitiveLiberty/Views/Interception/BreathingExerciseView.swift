import SwiftUI

struct BreathingExerciseView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    
    @State private var phase: BreathPhase = .inhale
    @State private var counter = 4
    @State private var remainingSeconds = 60
    @State private var circleScale: CGFloat = 0.55
    @State private var isRunning = true
    @State private var timer: Timer? = nil
    
    enum BreathPhase: String {
        case inhale = "Inhale"
        case hold1 = "Hold"
        case exhale = "Exhale"
        case hold2 = "Rest"
        
        var prompt: String {
            switch self {
            case .inhale: return "Breathe in deeply through your nose..."
            case .hold1: return "Hold your breath gently..."
            case .exhale: return "Slowly release through your mouth..."
            case .hold2: return "Pause and be still..."
            }
        }
        
        var color: Color {
            switch self {
            case .inhale: return Color.clTeal
            case .hold1: return Color.clMarigold
            case .exhale: return Color.clViolet
            case .hold2: return Color.clEmerald
            }
        }
    }
    
    var body: some View {
        GeometryReader { geometry in
            let orbSize = min(300, min(geometry.size.width - 48, max(180, geometry.size.height * 0.34)))
            ZStack {
                CLAuraBackground()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: geometry.size.height < 700 ? 18 : 28) {
                // Top Dismiss
                HStack {
                    Spacer()
                    Button(action: {
                        stopTimer()
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 28))
                            .foregroundColor(Color.clTextTertiary)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                
                VStack(spacing: 8) {
                    Text("Breathing")
                        .font(.system(size: 28, weight: .regular, design: .serif))
                        .foregroundColor(Color.clTextPrimary)

                    Text("A minute to return to yourself.")
                        .font(.footnote)
                        .foregroundColor(Color.clTextSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)

                    Text(String(format: "%02d:%02d", remainingSeconds / 60, remainingSeconds % 60))
                        .font(.system(size: 48, weight: .regular, design: .serif))
                        .foregroundColor(Color.clTextPrimary)

                    Text("Inhale • Hold • Exhale • Rest")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(Color.clCerulean)
                }
                
                // Breathing Orb Circle
                ZStack {
                    // Outer soft radiant corona
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [phase.color.opacity(0.25), Color.clear],
                                center: .center,
                                startRadius: 40,
                                endRadius: 150
                            )
                        )
                        .frame(width: orbSize, height: orbSize)
                        .scaleEffect(circleScale * 1.25)
                    
                    // Main animated colorful orb
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [phase.color.opacity(0.85), Color.clSunset.opacity(0.8)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: orbSize * 0.57, height: orbSize * 0.57)
                        .scaleEffect(circleScale)
                        .shadow(color: phase.color.opacity(0.4), radius: 24, y: 6)
                    
                    // Center counter & phase
                    VStack(spacing: 4) {
                        Text(phase.rawValue.uppercased())
                            .font(.caption2)
                            .fontWeight(.bold)
                            .tracking(2.5)
                            .foregroundColor(.white.opacity(0.9))
                        
                        Text("\(counter)")
                            .font(.system(size: 46, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                    }
                }
                .frame(width: orbSize, height: orbSize)
                
                Text(phase.prompt)
                    .font(.headline)
                    .fontWeight(.medium)
                    .foregroundColor(Color.clTextPrimary)
                    .multilineTextAlignment(.center)
                    .animation(.easeInOut, value: phase)
                
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 20)
                }
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            Button(action: {
                    stopTimer()
                    HapticManager.success()
                    appState.recordAlternativeChoice()
                    appState.dismissInterception()
                    dismiss()
                }) {
                    Text("End Exercise")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(CLGradients.sunset)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .shadow(color: Color.clSunset.opacity(0.3), radius: 10, y: 5)
                }
                .buttonStyle(.clBounce)
                .padding(.horizontal, 24)
                .padding(.top, 10)
                .padding(.bottom, 8)
                .background(.ultraThinMaterial)
        }
        .onAppear {
            startBreathingCycle()
        }
        .onDisappear {
            stopTimer()
        }
    }
    
    private func startBreathingCycle() {
        withAnimation(.easeInOut(duration: 4.0)) {
            circleScale = 1.0
        }
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            DispatchQueue.main.async {
                if remainingSeconds > 0 {
                    remainingSeconds -= 1
                }
                if remainingSeconds == 0 {
                    stopTimer()
                    HapticManager.success()
                } else if counter > 1 {
                    counter -= 1
                } else {
                    nextPhase()
                }
            }
        }
    }
    
    private func nextPhase() {
        counter = 4
        HapticManager.medium()
        
        switch phase {
        case .inhale:
            phase = .hold1
            // keep expanded
        case .hold1:
            phase = .exhale
            withAnimation(.easeInOut(duration: 4.0)) {
                circleScale = 0.55
            }
        case .exhale:
            phase = .hold2
            // keep contracted
        case .hold2:
            phase = .inhale
            withAnimation(.easeInOut(duration: 4.0)) {
                circleScale = 1.0
            }
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}
