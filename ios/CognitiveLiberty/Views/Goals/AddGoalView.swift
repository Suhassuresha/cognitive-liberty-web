import SwiftUI

struct AddGoalView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState

    @State private var title: String
    @State private var details: String
    @State private var category: GoalCategory
    @State private var isPrimary: Bool
    @State private var appearancePhase: CGFloat = 0
    private let goalToEdit: Goal?

    init(goalToEdit: Goal? = nil) {
        self.goalToEdit = goalToEdit
        _title = State(initialValue: goalToEdit?.title ?? "")
        _details = State(initialValue: goalToEdit?.details ?? "")
        _category = State(initialValue: goalToEdit?.category ?? .learning)
        _isPrimary = State(initialValue: goalToEdit?.isPrimary ?? false)
    }

    private func categoryColor(for cat: GoalCategory) -> Color {
        switch cat {
        case .learning, .personalGrowth: return Color.clViolet
        case .health, .mindfulness, .fitness: return Color.clEmerald
        case .creativity, .adventure: return Color.clSunset
        case .relationships, .community, .career: return Color.clCerulean
        case .finance: return Color.clMarigold
        case .spirituality: return Color.clPeach
        case .home: return Color.clTeal
        case .general: return Color.clTextSecondary
        }
    }

    private func categoryTitle(for cat: GoalCategory) -> String {
        cat.rawValue
    }

    private func categorySubtitle(for cat: GoalCategory) -> String {
        switch cat {
        case .health: return "Mind and body"
        case .career: return "Work and craft"
        case .learning: return "Skills and ideas"
        case .creativity: return "Make and explore"
        case .relationships: return "People you care for"
        case .fitness: return "Movement and strength"
        case .mindfulness: return "Presence and calm"
        case .finance: return "Money and stability"
        case .personalGrowth: return "Habits and character"
        case .spirituality: return "Meaning and values"
        case .community: return "Belonging and service"
        case .home: return "Space and daily life"
        case .adventure: return "Travel and discovery"
        case .general: return "A little bit of everything"
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        HStack {
                            Button("Cancel") { dismiss() }
                                .font(.subheadline.weight(.semibold))
                                .foregroundColor(Color.clTextSecondary)
                                .frame(minHeight: 44)
                            Spacer()
                        }
                        .padding(.top, 4)

                        // Header
                        VStack(spacing: 12) {
                            Text(goalToEdit == nil ? "Add Goal" : "Edit Goal")
                                .font(.system(.largeTitle, design: .serif, weight: .bold))
                                .foregroundColor(Color.clTextPrimary)
                                .multilineTextAlignment(.center)

                            Text(goalToEdit == nil ? "Make it personal and easy to return to." : "Shape this goal to fit you better.")
                                .font(.subheadline)
                                .foregroundColor(Color.clTextSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 30)
                        }
                        .padding(.top, 20)
                        .offset(y: appearancePhase * -20)
                        .opacity(appearancePhase)

                        // Goal Input Section
                        VStack(alignment: .leading, spacing: 16) {
                            Text("GOAL NAME")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .tracking(2)
                                .foregroundColor(Color.clTextSecondary)
                                .padding(.leading, 4)

                            TextField("e.g. Master the art of deep work", text: $title)
                                .font(.system(.title2, design: .serif, weight: .medium))
                                .padding(24)
                                .background(Color.clSurface.opacity(0.6))
                                .foregroundColor(Color.clTextPrimary)
                                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                                        .stroke(Color.clBorder, lineWidth: 1)
                                )
                                .shadow(color: Color.black.opacity(0.03), radius: 10, y: 5)
                        }
                        .offset(y: appearancePhase * 20)
                        .opacity(appearancePhase)

                        VStack(alignment: .leading, spacing: 10) {
                            Text("GOAL DETAILS")
                                .font(.caption2.weight(.bold))
                                .tracking(1.5)
                                .foregroundColor(Color.clTextSecondary)
                                .padding(.leading, 4)

                            ZStack(alignment: .topLeading) {
                                TextEditor(text: $details)
                                    .font(.system(size: 15))
                                    .foregroundColor(Color.clTextPrimary)
                                    .scrollContentBackground(.hidden)
                                    .frame(minHeight: 96)

                                if details.isEmpty {
                                    Text("Add a note, milestone, or reason this matters…")
                                        .font(.system(size: 15))
                                        .foregroundColor(Color.clTextTertiary)
                                        .padding(.horizontal, 5)
                                        .padding(.vertical, 8)
                                        .allowsHitTesting(false)
                                }
                            }
                            .padding(12)
                            .background(Color.clSurface)
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .stroke(Color.clBorder, lineWidth: 1)
                            )
                        }
                        .offset(y: appearancePhase * 30)
                        .opacity(appearancePhase)

                        // Category Selection
                        VStack(alignment: .leading, spacing: 16) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Choose a category")
                                    .font(.headline)
                                    .foregroundColor(Color.clTextPrimary)
                                Text("What part of life will this goal support?")
                                    .font(.caption)
                                    .foregroundColor(Color.clTextSecondary)
                            }
                            .padding(.leading, 4)

                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 145), spacing: 12)], spacing: 12) {
                                ForEach(GoalCategory.allCases, id: \.self) { cat in
                                    let catCol = categoryColor(for: cat)
                                    Button(action: {
                                        HapticManager.light()
                                        withAnimation(.snappy(duration: 0.22)) {
                                            category = cat
                                        }
                                    }) {
                                        HStack(spacing: 10) {
                                            Image(systemName: cat.symbolName)
                                                .font(.system(size: 17, weight: .semibold))
                                                .foregroundColor(catCol)
                                                .frame(width: 38, height: 38)
                                                .background(catCol.opacity(0.12), in: Circle())

                                            VStack(alignment: .leading, spacing: 3) {
                                                Text(categoryTitle(for: cat))
                                                    .font(.system(size: 13, weight: .semibold))
                                                    .foregroundColor(Color.clTextPrimary)
                                                    .lineLimit(1)
                                                Text(categorySubtitle(for: cat))
                                                    .font(.system(size: 10, weight: .regular))
                                                    .foregroundColor(Color.clTextSecondary)
                                                    .lineLimit(1)
                                            }
                                            Spacer(minLength: 0)
                                        }
                                        .padding(.horizontal, 10)
                                        .frame(maxWidth: .infinity, minHeight: 70, alignment: .leading)
                                        .background(category == cat ? catCol.opacity(0.09) : Color.clSurface)
                                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                                .stroke(category == cat ? catCol.opacity(0.8) : Color.clBorder, lineWidth: category == cat ? 1.5 : 1)
                                        )
                                    }
                                    .buttonStyle(.clBounce)
                                    .accessibilityAddTraits(category == cat ? .isSelected : [])
                                }
                            }
                        }
                        .offset(y: appearancePhase * 40)
                        .opacity(appearancePhase)

                        // Primary Focus Ritual
                        VStack(spacing: 20) {
                            Toggle(isOn: $isPrimary) {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Primary anchor")
                                        .font(.headline)
                                        .foregroundColor(Color.clTextPrimary)
                                    Text("Let this goal call you back to purpose.")
                                        .font(.caption)
                                        .foregroundColor(Color.clTextSecondary)
                                }
                            }
                            .tint(Color.clSunset)
                            .padding(24)
                            .background(Color.clSurface.opacity(0.5))
                            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 24, style: .continuous)
                                    .stroke(Color.clBorder, lineWidth: 1)
                            )
                        }
                        .offset(y: appearancePhase * 60)
                        .opacity(appearancePhase)

                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
                .scrollDismissesKeyboard(.interactively)
            }
            .safeAreaInset(edge: .bottom, spacing: 0) {
                commitButton
            }
            .navigationBarHidden(true)
            .onAppear {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.1)) {
                    appearancePhase = 1
                }
            }
        }
    }

    private var commitButton: some View {
        Button(action: saveGoal) {
            Text(goalToEdit == nil ? (title.trimmingCharacters(in: .whitespaces).isEmpty ? "Define Vision" : "Commit to goal") : "Save changes")
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    ZStack {
                        if title.trimmingCharacters(in: .whitespaces).isEmpty {
                            Color.clTextTertiary
                        } else {
                            CLGradients.sunset
                        }
                    }
                )
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
        .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
        .buttonStyle(.clBounce)
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 8)
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial)
    }

    private func saveGoal() {
        let cleanTitle = title.trimmingCharacters(in: .whitespaces)
        guard !cleanTitle.isEmpty else { return }

        HapticManager.success()

        if var existingGoal = goalToEdit {
            let wasPrimary = existingGoal.isPrimary
            existingGoal.title = cleanTitle
            existingGoal.details = details.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                ? nil
                : details.trimmingCharacters(in: .whitespacesAndNewlines)
            existingGoal.category = category
            existingGoal.isPrimary = isPrimary
            appState.updateGoal(existingGoal)

            if isPrimary {
                appState.setPrimaryGoal(existingGoal)
            } else if wasPrimary {
                if let nextPrimary = appState.goals.first(where: { $0.id != existingGoal.id }) {
                    appState.setPrimaryGoal(nextPrimary)
                } else {
                    existingGoal.isPrimary = true
                    appState.updateGoal(existingGoal)
                }
            }
        } else {
            let newGoal = Goal(
                title: cleanTitle,
                category: category,
                isPrimary: isPrimary || appState.goals.isEmpty,
                details: details.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    ? nil
                    : details.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            appState.addGoal(newGoal)
            if newGoal.isPrimary {
                appState.setPrimaryGoal(newGoal)
            }
        }
        dismiss()
    }
}
