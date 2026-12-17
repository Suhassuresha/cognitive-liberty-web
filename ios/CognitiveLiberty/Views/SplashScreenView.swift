import SwiftUI

struct SplashScreenView: View {
    @EnvironmentObject var appState: AppState
    @State private var isActive = false
    @State private var opacity = 0.0
    @State private var scale = 0.8

    var body: some View {
        ZStack {
            // Using the auras from Theme.swift for a dreamy background
            CLAuraBackground()

            VStack(spacing: 20) {
                CognitiveLibertyLogo()
                    .scaleEffect(scale)
                    .opacity(opacity)

                Text("Cognitive Liberty")
                    .font(.system(size: 28, weight: .light, design: .serif))
                    .foregroundColor(Color.clTextPrimary)
                    .opacity(opacity)
                    .tracking(4)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.2)) {
                self.opacity = 1.0
                self.scale = 1.0
            }

            // Transition to main app after 2.5 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                withAnimation(.easeInOut(duration: 0.8)) {
                    self.isActive = true
                }
            }
        }
    }
}
