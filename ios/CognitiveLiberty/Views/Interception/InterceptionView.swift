import SwiftUI

struct InterceptionView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingAlternatives = false
    @State private var pulseScale: CGFloat = 0.96
    @State private var rotationAngle: Double = 0
    
    var body: some View {
        ZStack {
            CLAuraBackground()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    // Top App Warning Badge
                    topStatusBadge
                        .padding(.top, 16)
                    
                    // Central Iridescent Solar Breathing Orb
                    iridescentOrb
                    
                    // Core Reflection Prompt
                    VStack(spacing: 8) {
                        Text("Pause & Reflect")
                            .font(.system(size: 32, weight: .bold, design: .serif))
                            .foregroundColor(Color.clTextPrimary)
                        
                        Text("A pause is a place to choose.\nWhat were you hoping to find?")
                            .font(.subheadline)
                            .foregroundColor(Color.clTextSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                    }
                    
                    // Primary Goal & Future Self Anchor Card
                    anchorCard
                    
                    // Action Buttons
                    actionButtonsSection
                        .padding(.top, 4)
                    
                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
            }
        }
        .sheet(isPresented: $showingAlternatives) {
            DoSomethingBetterView()
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 3.5).repeatForever(autoreverses: true)) {
                pulseScale = 1.06
            }
            withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
                rotationAngle = 360
            }
        }
    }
    
    // MARK: - Subviews
    
    private var topStatusBadge: some View {
        let appName = AppSchemes.displayName(for: appState.interceptedAppName)
        let count = appState.todayOpenCount(for: appState.interceptedAppName)
        let limit = appState.monitoredApps.first(where: { $0.name.lowercased() == appState.interceptedAppName.lowercased() })?.dailyFreeOpens ?? 3
        
        return HStack(spacing: 8) {
            Image(systemName: "hand.raised.fill")
                .foregroundColor(Color.clSunset)
                .font(.footnote)
            
            Text("Opening \(appName)")
                .fontWeight(.semibold)
                .foregroundColor(Color.clTextPrimary)
            
            Text("•")
                .foregroundColor(Color.clTextTertiary)
            
            Text("\(count) / \(limit) opens today")
                .foregroundColor(Color.clSunset)
                .fontWeight(.medium)
        }
        .font(.caption)
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(Color.clSurface)
        .clipShape(Capsule())
        .overlay(
            Capsule()
                .stroke(Color.clBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.04), radius: 8, y: 3)
    }
    
    private var iridescentOrb: some View {
        ZStack {
            // Outermost soft radiant corona matching Page 4 Journey Progress
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color.clCyan.opacity(0.25), Color.clViolet.opacity(0.2), Color.clSunset.opacity(0.15), Color.clear],
                        center: .center,
                        startRadius: 20,
                        endRadius: 130
                    )
                )
                .frame(width: 260, height: 260)
                .scaleEffect(pulseScale * 1.15)
            
            // Mid glow rotating iridescent corona
            Circle()
                .fill(CLGradients.journeyAngular)
                .frame(width: 154, height: 154)
                .scaleEffect(pulseScale)
                .rotationEffect(.degrees(rotationAngle))
                .blur(radius: 14)
                .opacity(0.85)
            
            // Inner Core Luminous Sphere (exact Journey progress gradient)
            Circle()
                .fill(CLGradients.journeyOrb)
                .frame(width: 124, height: 124)
                .scaleEffect(pulseScale)
                .overlay(
                    Image(systemName: "sparkle")
                        .font(.system(size: 38, weight: .light))
                        .foregroundColor(.white.opacity(0.95))
                )
                .shadow(color: Color.clViolet.opacity(0.35), radius: 18, x: -6, y: -4)
                .shadow(color: Color.clSunset.opacity(0.35), radius: 18, x: 6, y: 6)
        }
        .frame(height: 200)
    }
    
    private var anchorCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let goal = appState.primaryGoal {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Image(systemName: goal.category.symbolName)
                            .font(.caption.weight(.semibold))
                            .foregroundColor(Color.clSunset)
                        Text("YOUR PRIMARY FOCUS")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .tracking(1.4)
                            .foregroundColor(Color.clSunset)
                    }
                    
                    Text(goal.title)
                        .font(.headline)
                        .foregroundColor(Color.clTextPrimary)

                    if let details = goal.details, !details.isEmpty {
                        Text(details)
                            .font(.caption)
                            .foregroundColor(Color.clTextSecondary)
                            .lineLimit(2)
                    }
                }
            }
            
            if !appState.futureSelf.statement.isEmpty {
                Divider()
                    .background(Color.clBorder)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("WHO YOU ARE BECOMING")
                        .font(.caption2)
                        .fontWeight(.bold)
                        .tracking(1.4)
                        .foregroundColor(Color.clCerulean)
                    
                    Text("“\(appState.futureSelf.statement)”")
                        .font(.subheadline)
                        .italic()
                        .foregroundColor(Color.clTextSecondary)
                        .lineSpacing(3)
                }
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .clCard()
    }
    
    private var actionButtonsSection: some View {
        VStack(spacing: 12) {
            // Option 1: Go Back (Primary)
            Button(action: {
                HapticManager.success()
                appState.goBack()
            }) {
                HStack(spacing: 8) {
                    Image(systemName: "arrow.uturn.backward")
                        .font(.headline)
                    Text("Go Back — Stay Centered")
                        .font(.headline)
                        .fontWeight(.bold)
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(CLGradients.sunset)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .shadow(color: Color.clSunset.opacity(0.35), radius: 12, y: 6)
            }
            .buttonStyle(.clBounce)
            
            // Option 2: Do Something Better
            Button(action: {
                HapticManager.light()
                showingAlternatives = true
            }) {
                HStack(spacing: 8) {
                    Image(systemName: "sparkles")
                        .font(.subheadline)
                        .foregroundColor(Color.clViolet)
                    Text("Choose an Alternative")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(Color.clTextPrimary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(Color.clSurface)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(Color.clViolet.opacity(0.3), lineWidth: 1.2)
                )
                .shadow(color: Color.black.opacity(0.04), radius: 8, y: 3)
            }
            .buttonStyle(.clBounce)
            
            // Option 3: Continue anyway
            let appName = AppSchemes.displayName(for: appState.interceptedAppName)
            let cooldown = appState.monitoredApps.first(where: { $0.name.lowercased() == appState.interceptedAppName.lowercased() })?.cooldownMinutes ?? 30
            
            if appState.monitoredApps.contains(where: { $0.name.lowercased() == appState.interceptedAppName.lowercased() }) || AppSchemes.urlScheme(for: appState.interceptedAppName) != nil {
                Button(action: {
                    HapticManager.warning()
                    appState.continueToApp()
                }) {
                    VStack(spacing: 2) {
                        Text("Continue to \(appName) anyway")
                            .font(.footnote)
                            .foregroundColor(Color.clTextSecondary)
                            .underline()

                        Text("(Pauses check-ins for \(cooldown) minutes)")
                            .font(.caption2)
                            .foregroundColor(Color.clTextTertiary)
                    }
                    .padding(.top, 4)
                }
                .buttonStyle(.plain)
            }
        }
    }
}
