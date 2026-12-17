import SwiftUI

struct JournalView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingAddEntry = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        // Header
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Journal")
                                    .font(.system(.largeTitle, design: .serif, weight: .bold))
                                    .foregroundColor(Color.clTextPrimary)
                                
                                Text("A few words can make a moment clearer.")
                                    .font(.footnote)
                                    .foregroundColor(Color.clTextSecondary)
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                HapticManager.light()
                                showingAddEntry = true
                            }) {
                                Image(systemName: "square.and.pencil")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(Color.clViolet)
                                    .padding(11)
                                    .background(Color.clViolet.opacity(0.12))
                                    .clipShape(Circle())
                            }
                        }
                        .padding(.top, 8)
                        
                        // Prompt card from the Figma journal screen
                        dailyPromptCard
                        
                        // Journal Entries Section
                        HStack {
                            Text("Entries")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(Color.clTextPrimary)
                            
                            Spacer()
                            
                            Text(entryCountLabel)
                                .font(.caption)
                                .foregroundColor(Color.clTextSecondary)
                        }
                        .padding(.top, 4)
                        
                        if appState.journalEntries.isEmpty {
                            emptyJournalView
                        } else {
                            LazyVStack(spacing: 12) {
                                ForEach(appState.journalEntries) { entry in
                                    journalEntryRow(entry: entry)
                                }
                            }
                        }
                        
                        Spacer(minLength: 24)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingAddEntry) {
                AddEntryView()
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
        }
    }
    
    private var dailyPromptCard: some View {
        Button {
            HapticManager.light()
            showingAddEntry = true
        } label: {
            VStack(alignment: .leading, spacing: 10) {
                Text("Today’s prompt")
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(Color.clTextPrimary)
                Text("What pulled at your attention today?")
                    .font(.caption)
                    .foregroundColor(Color.clTextSecondary)
            }
            .padding(16)
            .clCard(cornerRadius: 18)
        }
        .buttonStyle(.clBounce)
    }

    private var entryCountLabel: String {
        let count = appState.journalEntries.count
        return count == 1 ? "1 entry" : "\(count) entries"
    }

    private func metricPill(label: String, count: Int, color: Color, icon: String) -> some View {
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.caption2)
                Text("\(count)")
                    .font(.title3)
                    .fontWeight(.bold)
            }
            .foregroundColor(color)
            
            Text(label)
                .font(.caption2)
                .foregroundColor(Color.clTextSecondary)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(color.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
    
    private func journalEntryRow(entry: JournalEntry) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(formatDate(entry.date))
                .font(.caption.weight(.semibold))
                .foregroundColor(Color.clTextPrimary)

            Text(entry.note.isEmpty ? entry.mood : entry.note)
                .font(.caption)
                .foregroundColor(Color.clTextSecondary)
                .lineLimit(3)
        }
        .padding(14)
        .clCard(cornerRadius: 18)
        .contextMenu {
            Button(role: .destructive) {
                if let idx = appState.journalEntries.firstIndex(where: { $0.id == entry.id }) {
                    appState.deleteJournalEntry(at: IndexSet(integer: idx))
                }
            } label: {
                Label("Delete Entry", systemImage: "trash")
            }
        }
    }

    private var emptyJournalView: some View {
        VStack(spacing: 14) {
            Image(systemName: "pencil.and.scribble")
                .font(.system(size: 34))
                .foregroundColor(Color.clViolet)
                .padding(.top, 16)
            
            Text("No entries yet")
                .font(.headline)
                .foregroundColor(Color.clTextPrimary)
            
            Text("Give the day a little space. Start with one thing you noticed.")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundColor(Color.clTextSecondary)
                .padding(.horizontal, 24)
            
            Button(action: {
                HapticManager.light()
                showingAddEntry = true
            }) {
                Text("Write a reflection")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(CLGradients.violetJournal)
                    .clipShape(Capsule())
                    .shadow(color: Color.clViolet.opacity(0.3), radius: 8, y: 4)
            }
            .buttonStyle(.clBounce)
            .padding(.bottom, 16)
        }
        .frame(maxWidth: .infinity)
        .clCard(cornerRadius: 22)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        if Calendar.current.isDateInToday(date) {
            formatter.dateFormat = "h:mm a"
            return "Today, " + formatter.string(from: date)
        } else if Calendar.current.isDateInYesterday(date) {
            formatter.dateFormat = "h:mm a"
            return "Yesterday, " + formatter.string(from: date)
        } else {
            formatter.dateFormat = "MMM d, h:mm a"
            return formatter.string(from: date)
        }
    }
}
