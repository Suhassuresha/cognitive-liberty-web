import SwiftUI

struct GoalsView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingAddGoal = false
    @State private var showingEditFutureSelf = false
    @State private var showingBreathingExercise = false
    @State private var goalToEdit: Goal?
    
    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Good morning,"
        case 12..<17: return "Good afternoon,"
        case 17..<22: return "Good evening,"
        default: return "Good night,"
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        screenHeader

                        mindfulnessCard
                        dailyIntentionCard
                        focusSummaryCard
                        timeReturnedCard

                        // Future Self Identity Card
                        futureSelfCard

                        // Active Goals Section
                        goalsSection

                        Spacer(minLength: 24)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingAddGoal) {
                AddGoalView()
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showingEditFutureSelf) {
                EditFutureSelfView()
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
            .sheet(item: $goalToEdit) { goal in
                AddGoalView(goalToEdit: goal)
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
            .fullScreenCover(isPresented: $showingBreathingExercise) {
                BreathingExerciseView()
            }
        }
    }

    private var screenHeader: some View {
        HStack(alignment: .top, spacing: 10) {
            CognitiveLibertyMark(size: 32)
                .padding(.top, 3)
            greetingText
                .frame(maxWidth: .infinity, alignment: .leading)
            settingsButton
                .padding(.top, 2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 8)
    }

    private var greetingText: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(greeting)
                .font(.system(.largeTitle, design: .serif, weight: .bold))
                .foregroundColor(Color.clTextPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.68)

            Text("Reclaim your sovereign attention.")
                .font(.footnote)
                .foregroundColor(Color.clTextSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var settingsButton: some View {
        Button(action: {
            HapticManager.light()
            appState.selectedTab = .settings
        }) {
            Image(systemName: "gearshape")
                .font(.system(size: 17, weight: .medium))
                .foregroundColor(Color.clTextSecondary)
                .frame(width: 40, height: 40)
                .background(Color.clSurface)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.clBorder, lineWidth: 1))
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Settings")
    }
    
    // MARK: - Mindfulness Access

    private var mindfulnessCard: some View {
        Button(action: {
            HapticManager.selection()
            showingBreathingExercise = true
        }) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(Color.clTeal.opacity(0.2))
                        .frame(width: 44, height: 44)

                    Image(systemName: "wind")
                        .font(.system(size: 20))
                        .foregroundColor(Color.clTeal)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text("Quick Stillness")
                        .font(.headline)
                        .foregroundColor(Color.clTextPrimary)

                    Text("Box breathing to reset your nervous system")
                        .font(.caption)
                        .foregroundColor(Color.clTextSecondary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(Color.clTextTertiary)
            }
            .padding(18)
            .clCard(cornerRadius: 20)
        }
        .buttonStyle(.clBounce)
    }

    // MARK: - Daily Intention Card
    
    private var dailyIntentionCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            ViewThatFits(in: .horizontal) {
                HStack {
                    intentionLabel
                    Spacer(minLength: 8)
                    changeIntentionButton
                }

                VStack(alignment: .leading, spacing: 10) {
                    intentionLabel
                    HStack {
                        Spacer()
                        changeIntentionButton
                    }
                }
            }

            Text("“\(appState.dailyIntention)”")
                .font(.system(.title3, design: .serif, weight: .medium))
                .foregroundColor(Color.clTextPrimary)
                .italic()
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.clPeach.opacity(0.20))
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous).stroke(Color.clSunset.opacity(0.18), lineWidth: 1))
    }

    private var intentionLabel: some View {
        Text("TODAY’S INTENTION")
            .font(.caption2)
            .fontWeight(.bold)
            .tracking(1.8)
            .foregroundColor(Color.clSunset)
    }

    private var changeIntentionButton: some View {
        Button(action: {
            HapticManager.selection()
            withAnimation(.easeInOut) {
                appState.shuffleDailyIntention()
            }
        }) {
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.triangle.2.circlepath")
                            .font(.caption2)
                        Text("Change intention")
                            .font(.caption2)
                            .fontWeight(.medium)
                    }
                    .foregroundColor(Color.clSunset)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.clSunset.opacity(0.10))
                    .clipShape(Capsule())
                }
        .buttonStyle(.plain)
    }
    
    // MARK: - Figma Focus Summary

    private var focusSummaryCard: some View {
        let focusRate = appState.focusRatePercentage
        let primaryGoal = appState.primaryGoal?.title ?? "Choose a focus goal"

        return VStack(alignment: .leading, spacing: 10) {
            Text("Your focus")
                .font(.subheadline.weight(.semibold))
                .foregroundColor(Color.clTextPrimary)

            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text("\(focusRate)%")
                    .font(.system(.largeTitle, design: .serif, weight: .regular))
                    .foregroundColor(Color.clTeal)
                Text(primaryGoal)
                    .font(.caption)
                    .foregroundColor(Color.clTextSecondary)
                    .lineLimit(1)
            }

            ProgressView(value: Double(focusRate), total: 100)
                .tint(Color.clTeal)
        }
        .padding(16)
        .clCard(cornerRadius: 18)
    }

    private var timeReturnedCard: some View {
        let returnMoments = appState.todayResistedCount()
        return VStack(alignment: .leading, spacing: 6) {
            Text("Today, so far")
                .font(.subheadline.weight(.semibold))
                .foregroundColor(Color.clTextPrimary)
            Text("\(returnMoments) mindful choices")
                .font(.caption)
                .foregroundColor(Color.clTextSecondary)
        }
        .padding(16)
        .clCard(cornerRadius: 18)
    }

    private func snapshotMetric(value: Int, label: String, icon: String, color: Color) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(color)
                .frame(width: 30, height: 30)
                .background(color.opacity(0.12), in: Circle())

            Text("\(value)")
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundColor(Color.clTextPrimary)

            Text(label)
                .font(.caption2)
                .fontWeight(.medium)
                .foregroundColor(Color.clTextSecondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color.clBackgroundAlt.opacity(0.55), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
    
    // MARK: - Future Self Card
    
    private var futureSelfCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "sparkles")
                        .font(.caption)
                        .foregroundColor(Color.clMarigold)
                    Text("FUTURE SELF IDENTITY")
                        .font(.caption2)
                        .fontWeight(.bold)
                        .tracking(1.4)
                        .foregroundColor(Color.clTextSecondary)
                }
                
                Spacer()
                
                Button(action: {
                    HapticManager.light()
                    showingEditFutureSelf = true
                }) {
                    Text(appState.futureSelf.statement.isEmpty ? "Set Vision" : "Edit")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(Color.clCerulean)
                }
            }
            
            if appState.futureSelf.statement.isEmpty {
                Text("Tap here to define who you are becoming. This identity will anchor your decisions when distractions call.")
                    .font(.subheadline)
                    .foregroundColor(Color.clTextSecondary)
                    .italic()
                    .onTapGesture {
                        showingEditFutureSelf = true
                    }
            } else {
                Text("“\(appState.futureSelf.statement)”")
                    .font(.system(size: 16, weight: .medium, design: .serif))
                    .foregroundColor(Color.clTextPrimary)
                    .italic()
                    .lineSpacing(4)
                    .onTapGesture {
                        showingEditFutureSelf = true
                    }
            }
        }
        .padding(20)
        .clCard()
    }
    
    // MARK: - Goals Section
    
    private var goalsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Active Focus Roadmaps")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(Color.clTextPrimary)
                
                Spacer()
                
                Button(action: {
                    HapticManager.light()
                    showingAddGoal = true
                }) {
                    HStack(spacing: 4) {
                        Image(systemName: "plus")
                            .font(.system(size: 12, weight: .bold))
                        Text("Add Goal")
                    }
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(Color.clTextPrimary)
                    .clipShape(Capsule())
                }
            }
            
            if appState.goals.isEmpty {
                emptyGoalsView
            } else {
                LazyVStack(spacing: 12) {
                    ForEach(appState.goals) { goal in
                        GoalRowView(
                            goal: goal,
                            onTogglePrimary: { appState.setPrimaryGoal(goal) },
                            onEdit: { goalToEdit = goal },
                            onDelete: {
                                if let idx = appState.goals.firstIndex(where: { $0.id == goal.id }) {
                                    appState.deleteGoal(at: IndexSet(integer: idx))
                                }
                            }
                        )
                    }
                }
            }
        }
    }
    
    private var emptyGoalsView: some View {
        VStack(spacing: 14) {
            Image(systemName: "target")
                .font(.system(size: 36))
                .foregroundColor(Color.clSunset)
                .padding(.top, 14)
            
            Text("No Active Goals Yet")
                .font(.headline)
                .foregroundColor(Color.clTextPrimary)
            
            Text("Add 1–3 meaningful goals to anchor your attention whenever you open distracting apps.")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundColor(Color.clTextSecondary)
                .padding(.horizontal, 24)
            
            Button(action: {
                HapticManager.light()
                showingAddGoal = true
            }) {
                Text("Create First Focus Goal")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(CLGradients.sunset)
                    .clipShape(Capsule())
                    .shadow(color: Color.clSunset.opacity(0.3), radius: 8, y: 4)
            }
            .padding(.bottom, 16)
        }
        .frame(maxWidth: .infinity)
        .clCard()
    }
}

