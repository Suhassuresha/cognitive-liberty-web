import SwiftUI

struct EditFutureSelfView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    @State private var statement = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()
                
                ScrollView(showsIndicators: false) {
                  VStack(alignment: .leading, spacing: 20) {
                    Text("YOUR PERSONAL COMPASS")
                        .font(.headline)
                        .foregroundColor(Color.clTextPrimary)
                    
                    Text("Describe who you are becoming.")
                        .font(.caption)
                        .foregroundColor(Color.clTextSecondary)
                    
                    TextEditor(text: $statement)
                        .padding(14)
                        .scrollContentBackground(.hidden)
                        .background(Color.clSurface)
                        .foregroundColor(Color.clTextPrimary)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .stroke(Color.clBorder, lineWidth: 1)
                        )
                        .frame(minHeight: 160)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 4) {
                            Image(systemName: "lightbulb.fill")
                                .font(.caption2)
                                .foregroundColor(Color.clSunset)
                            Text("A little inspiration")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(Color.clTextPrimary)
                        }
                        
                        Text("“I am someone who builds with care, stays present with people I love, and chooses depth over distraction.”")
                            .font(.caption)
                            .foregroundColor(Color.clTextSecondary)
                            .italic()
                        
                        Text("“I direct my attention toward my craft, my family, and clear purpose.”")
                            .font(.caption)
                            .foregroundColor(Color.clTextSecondary)
                            .italic()
                    }
                    .padding(16)
                    .clCard(cornerRadius: 16)
                    
                    Spacer(minLength: 20)
                  }
                  .padding(20)
                }
            }
            .navigationTitle("Future Self Vision")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(Color.clTextSecondary)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save my vision") {
                        appState.futureSelf.statement = statement.trimmingCharacters(in: .whitespacesAndNewlines)
                        appState.saveFutureSelf()
                        HapticManager.success()
                        dismiss()
                    }
                    .fontWeight(.bold)
                    .foregroundColor(Color.clSunset)
                }
            }
            .onAppear {
                statement = appState.futureSelf.statement
            }
        }
    }
}
