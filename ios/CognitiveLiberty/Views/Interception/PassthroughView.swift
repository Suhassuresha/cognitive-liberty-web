import SwiftUI

struct PassthroughView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ZStack {
            Color.clBackground.opacity(0.96)
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                // Subtle glowing iridescent orb
                ZStack {
                    Circle()
                        .fill(CLGradients.sunset)
                        .frame(width: 72, height: 72)
                        .shadow(color: Color.clSunset.opacity(0.4), radius: 16)
                    
                    Image(systemName: "sparkles")
                        .font(.system(size: 28))
                        .foregroundColor(.white)
                }
                
                VStack(spacing: 6) {
                    Text("Stay Mindful")
                        .font(.system(size: 26, weight: .bold, design: .serif))
                        .foregroundColor(Color.clTextPrimary)
                    
                    let targetName = AppSchemes.displayName(for: appState.interceptedAppName)
                    let opens = appState.todayOpenCount(for: appState.interceptedAppName)
                    let limit = appState.monitoredApps.first(where: { $0.name.lowercased() == appState.interceptedAppName.lowercased() })?.dailyFreeOpens ?? 3
                    
                    Text("Opening \(targetName) • Open \(opens) of \(limit) today")
                        .font(.footnote)
                        .fontWeight(.medium)
                        .foregroundColor(Color.clSunset)
                }
                
                if let goal = appState.primaryGoal {
                    VStack(spacing: 6) {
                        Text("REMEMBER YOUR INTENTION")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .tracking(1.4)
                            .foregroundColor(Color.clTextSecondary)
                        
                        Text("“\(goal.title)”")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(Color.clTextPrimary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                    }
                    .padding(.vertical, 14)
                    .padding(.horizontal, 16)
                    .clCard(cornerRadius: 16)
                }
                
                ProgressView()
                    .tint(Color.clSunset)
                    .scaleEffect(0.9)
            }
            .padding(32)
        }
    }
}
