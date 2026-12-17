import SwiftUI

struct InsightsView: View {
    @EnvironmentObject var appState: AppState
    @State private var animateChart = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        // Header
                        VStack(alignment: .leading, spacing: 4) {
                            Text("A WIDER VIEW")
                                .font(.caption2.weight(.bold))
                                .tracking(1.3)
                                .foregroundColor(Color.clSunset)

                            Text("Cognitive Journey")
                                .font(.system(.largeTitle, design: .serif, weight: .regular))
                                .foregroundColor(Color.clTextPrimary)

                            Text("Notice your patterns without judgment.")
                                .font(.footnote)
                                .foregroundColor(Color.clTextSecondary)
                        }
                        .padding(.top, 8)
                        
                        // Iridescent Weekly Alignment Wave Card
                        weeklyWaveCard
                        
                        returnMomentsCard
                        mindfulMomentsCard
                        
                        Spacer(minLength: 24)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                withAnimation(.spring(response: 0.8, dampingFraction: 0.7)) {
                    animateChart = true
                }
            }
        }
    }
    
    private var returnMomentsCard: some View {
        let weekStart = Calendar.current.date(byAdding: .day, value: -6, to: Calendar.current.startOfDay(for: Date())) ?? Date()
        let count = appState.interceptionLogs.filter {
            $0.timestamp >= weekStart && ($0.choice == .goBack || $0.choice == .doBetter)
        }.count

        return VStack(alignment: .leading, spacing: 6) {
            Text("Return moments")
                .font(.subheadline.weight(.semibold))
                .foregroundColor(Color.clTextPrimary)
            Text("\(count) gentle pauses this week")
                .font(.caption)
                .foregroundColor(Color.clTextSecondary)
        }
        .padding(16)
        .clCard(cornerRadius: 18)
    }

    private var mindfulMomentsCard: some View {
        let count = appState.interceptionLogs.filter {
            $0.choice == .goBack || $0.choice == .doBetter
        }.count

        return VStack(alignment: .leading, spacing: 6) {
            Text("Mindful moments")
                .font(.subheadline.weight(.semibold))
                .foregroundColor(Color.clTextPrimary)
            Text("\(count) times you chose to pause")
                .font(.caption)
                .foregroundColor(Color.clTextSecondary)
        }
        .padding(16)
        .clCard(cornerRadius: 18)
    }

    // MARK: - Iridescent Weekly Wave Card
    
    private var weeklyWaveCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("ATTENTION RHYTHM")
                        .font(.caption2)
                        .fontWeight(.bold)
                        .tracking(1.6)
                        .foregroundColor(Color.clSunset)
                    
                    Text("More space to choose")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(Color.clTextPrimary)
                }
                
                Spacer()
                
                HStack(spacing: 4) {
                    Circle().fill(Color.clViolet).frame(width: 8, height: 8)
                    Circle().fill(Color.clCerulean).frame(width: 8, height: 8)
                    Circle().fill(Color.clSunset).frame(width: 8, height: 8)
                }
            }
            
            let dayScores = appState.weeklyDayScores
            
            GeometryReader { geo in
                let width = geo.size.width
                let height = geo.size.height
                let step = width / CGFloat(max(1, dayScores.count - 1))
                
                ZStack {
                    // Soft colorful gradient area fill
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: height))
                        for (index, stat) in dayScores.enumerated() {
                            let x = CGFloat(index) * step
                            let y = height - (CGFloat(stat.score) * height * (animateChart ? 0.82 : 0.2))
                            if index == 0 {
                                path.addLine(to: CGPoint(x: x, y: y))
                            } else {
                                let prevX = CGFloat(index - 1) * step
                                let prevY = height - (CGFloat(dayScores[index - 1].score) * height * (animateChart ? 0.82 : 0.2))
                                let midX = (prevX + x) / 2
                                path.addCurve(to: CGPoint(x: x, y: y), control1: CGPoint(x: midX, y: prevY), control2: CGPoint(x: midX, y: y))
                            }
                        }
                        path.addLine(to: CGPoint(x: width, y: height))
                        path.closeSubpath()
                    }
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.clViolet.opacity(0.20),
                                Color.clCerulean.opacity(0.12),
                                Color.clSunset.opacity(0.06),
                                Color.clear
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    
                    // Main iridescent stroke line
                    Path { path in
                        for (index, stat) in dayScores.enumerated() {
                            let x = CGFloat(index) * step
                            let y = height - (CGFloat(stat.score) * height * (animateChart ? 0.82 : 0.2))
                            if index == 0 {
                                path.move(to: CGPoint(x: x, y: y))
                            } else {
                                let prevX = CGFloat(index - 1) * step
                                let prevY = height - (CGFloat(dayScores[index - 1].score) * height * (animateChart ? 0.82 : 0.2))
                                let midX = (prevX + x) / 2
                                path.addCurve(to: CGPoint(x: x, y: y), control1: CGPoint(x: midX, y: prevY), control2: CGPoint(x: midX, y: y))
                            }
                        }
                    }
                    .stroke(
                        CLGradients.journey,
                        style: StrokeStyle(lineWidth: 3.5, lineCap: .round, lineJoin: .round)
                    )
                    .shadow(color: Color.clCerulean.opacity(0.35), radius: 6, y: 3)
                    
                    // Node points
                    ForEach(Array(dayScores.enumerated()), id: \.offset) { index, stat in
                        let x = CGFloat(index) * step
                        let y = height - (CGFloat(stat.score) * height * (animateChart ? 0.82 : 0.2))
                        
                        Circle()
                            .fill(Color.white)
                            .frame(width: 10, height: 10)
                            .overlay(
                                Circle()
                                    .stroke(Color.clCerulean, lineWidth: 2.5)
                            )
                            .shadow(color: Color.black.opacity(0.12), radius: 3)
                            .position(x: x, y: y)
                    }
                }
            }
            .frame(height: 120)
            .padding(.vertical, 6)
            
            HStack {
                ForEach(dayScores) { stat in
                    Text(stat.dayName)
                        .font(.caption2)
                        .fontWeight(.medium)
                        .foregroundColor(Color.clTextTertiary)
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(20)
        .clCard(cornerRadius: 22)
    }
    
    // MARK: - Focus Streak Banner
    
    private var focusStreakBanner: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                HStack(spacing: 8) {
                    Text("🔥")
                        .font(.title2)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(appState.consecutiveStreakDays == 0 ? "Start a mindful streak today" : "\(appState.consecutiveStreakDays) day mindful streak")
                            .font(.headline)
                            .foregroundColor(Color.clTextPrimary)
                        Text(appState.consecutiveStreakDays == 0 ? "One small pause is a beginning." : "You showed up for your attention.")
                            .font(.caption2)
                            .foregroundColor(Color.clTextSecondary)
                    }
                }
                
                Spacer()
            }
            
            // Multi-color progress spectrum bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.clBackgroundAlt)
                        .frame(height: 8)
                    
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [Color.clViolet, Color.clCerulean, Color.clEmerald, Color.clMarigold, Color.clSunset],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geo.size.width * CGFloat(min(1.0, Double(appState.consecutiveStreakDays) / 14.0)), height: 8)
                        .shadow(color: Color.clSunset.opacity(0.4), radius: 4)
                }
            }
            .frame(height: 8)
        }
        .padding(18)
        .clCard(cornerRadius: 20)
    }
    
    // MARK: - Bento Donut Card
    
    private var choicesDonutCard: some View {
        let resisted = appState.interceptionLogs.filter { $0.choice == .goBack || $0.choice == .doBetter }.count
        let continued = appState.interceptionLogs.filter { $0.choice == .continueToApp }.count
        let total = resisted + continued
        let ratio = total > 0 ? Double(resisted) / Double(total) : 0
        
        return VStack(spacing: 12) {
            Text("AWARENESS")
                .font(.caption2)
                .fontWeight(.bold)
                .tracking(1.4)
                .foregroundColor(Color.clTextSecondary)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            ZStack {
                Circle()
                    .stroke(Color.clSunset.opacity(0.2), lineWidth: 10)
                    .frame(width: 80, height: 80)
                
                Circle()
                    .trim(from: 0, to: animateChart ? CGFloat(ratio) : 0.0)
                    .stroke(
                        Color.clEmerald,
                        style: StrokeStyle(lineWidth: 10, lineCap: .round)
                    )
                    .frame(width: 80, height: 80)
                    .rotationEffect(.degrees(-90))
                    .shadow(color: Color.clEmerald.opacity(0.3), radius: 4)
                
                VStack(spacing: 0) {
                    Text(total > 0 ? "\(Int(ratio * 100))%" : "—")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundColor(Color.clTextPrimary)
                    Text(total > 0 ? "Refocused" : "No data")
                        .font(.system(size: 8, weight: .medium))
                        .foregroundColor(Color.clTextSecondary)
                }
            }
            .frame(height: 84)
            
            HStack(spacing: 8) {
                HStack(spacing: 4) {
                    Circle().fill(Color.clEmerald).frame(width: 6, height: 6)
                    Text("\(resisted) saved")
                        .font(.caption2)
                        .foregroundColor(Color.clTextSecondary)
                }
                HStack(spacing: 4) {
                    Circle().fill(Color.clSunset).frame(width: 6, height: 6)
                    Text("\(continued) pass")
                        .font(.caption2)
                        .foregroundColor(Color.clTextSecondary)
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .clCard(cornerRadius: 20)
    }
    
    // MARK: - Stats Summary Card
    
    private var statsSummaryCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("URGES TRANSCENDED")
                .font(.caption2)
                .fontWeight(.bold)
                .tracking(1.2)
                .foregroundColor(Color.clCerulean)
            
            Spacer()
            
            let count = appState.interceptionLogs.filter { $0.choice == .goBack || $0.choice == .doBetter }.count
            Text("\(count)")
                .font(.system(size: 34, weight: .bold, design: .serif))
                .foregroundColor(Color.clTextPrimary)
            
            Text("Mindful moments where you chose your vision over compulsive scrolling.")
                .font(.caption2)
                .foregroundColor(Color.clTextSecondary)
                .lineLimit(3)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .clCard(cornerRadius: 20)
    }
    
    // MARK: - A Simple Practice
    
    private var growthPillarsCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("A MINDFUL PRACTICE")
                .font(.caption2)
                .fontWeight(.bold)
                .tracking(1.4)
                .foregroundColor(Color.clTextSecondary)
            
            practiceRow(number: "01", title: "Pause", detail: "Notice the urge without judging it.", color: .clTeal)
            practiceRow(number: "02", title: "Choose", detail: "Reconnect with what matters to you.", color: .clViolet)
            practiceRow(number: "03", title: "Reflect", detail: "Capture what you learn along the way.", color: .clSunset)
        }
        .padding(20)
        .clCard(cornerRadius: 22)
    }
    
    private func practiceRow(number: String, title: String, detail: String, color: Color) -> some View {
        HStack(spacing: 12) {
            Text(number)
                .font(.caption2.weight(.bold))
                .foregroundColor(color)
                .frame(width: 34, height: 34)
                .background(color.opacity(0.12), in: Circle())

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(Color.clTextPrimary)
                Text(detail)
                    .font(.caption)
                    .foregroundColor(Color.clTextSecondary)
            }
            Spacer(minLength: 0)
        }
    }
}
