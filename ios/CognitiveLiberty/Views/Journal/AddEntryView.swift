import SwiftUI

struct AddEntryView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    
    @State private var mood = "Calm"
    @State private var alignment = 4
    @State private var note = ""
    var onSave: (() -> Void)? = nil
    
    let moods = ["Calm", "Focused", "Restless"]
    let alignmentLabels = [
        1: "Completely Drifted",
        2: "Struggled with Focus",
        3: "Moderate Alignment",
        4: "Mostly Focused & Present",
        5: "Deeply Aligned with Vision"
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("A MOMENT TO KEEP")
                                .font(.caption2.weight(.bold))
                                .tracking(1.3)
                                .foregroundColor(Color.clSunset)
                            Text("Add Journal Entry")
                                .font(.system(.largeTitle, design: .serif, weight: .regular))
                                .foregroundColor(Color.clTextPrimary)
                            Text("Give the day a little space.")
                                .font(.subheadline)
                                .foregroundColor(Color.clTextSecondary)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("What’s on your mind?")
                                .font(.caption)
                                .foregroundColor(Color.clTextSecondary)
                            ZStack(alignment: .topLeading) {
                                TextEditor(text: $note)
                                    .scrollContentBackground(.hidden)
                                    .foregroundColor(Color.clTextPrimary)
                                if note.isEmpty {
                                    Text("Today I noticed…")
                                        .font(.body)
                                        .foregroundColor(Color.clTextTertiary)
                                        .padding(.horizontal, 5)
                                        .padding(.vertical, 8)
                                        .allowsHitTesting(false)
                                }
                            }
                            .frame(minHeight: 140)
                        }
                        .padding(16)
                        .background(Color.clSurface)
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(Color.clBorder, lineWidth: 1))

                        VStack(alignment: .leading, spacing: 10) {
                            Text("Mood")
                                .font(.subheadline.weight(.semibold))
                                .foregroundColor(Color.clTextPrimary)
                            HStack(spacing: 8) {
                                ForEach(moods, id: \.self) { option in
                                    Button {
                                        HapticManager.light()
                                        mood = option
                                        alignment = option == "Focused" ? 5 : (option == "Restless" ? 2 : 4)
                                    } label: {
                                        Text(option)
                                            .font(.caption.weight(.medium))
                                            .foregroundColor(mood == option ? Color.clViolet : Color.clTextSecondary)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 8)
                                            .background(mood == option ? Color.clViolet.opacity(0.12) : Color.clear)
                                            .clipShape(Capsule())
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding(16)
                        .clCard(cornerRadius: 18)
                        Spacer(minLength: 40)
                    }
                    .padding(20)
                }
                .scrollDismissesKeyboard(.interactively)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("‹ Back") { dismiss() }
                        .foregroundColor(Color.clTextSecondary)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveEntry()
                    }
                    .fontWeight(.bold)
                    .foregroundColor(Color.clSunset)
                }
            }
        }
    }
    
    private func saveEntry() {
        let entry = JournalEntry(
            mood: mood,
            alignment: alignment,
            note: note.trimmingCharacters(in: .whitespacesAndNewlines),
            date: Date(),
            source: .manual
        )
        appState.addJournalEntry(entry)
        HapticManager.success()
        onSave?()
        dismiss()
    }
}
