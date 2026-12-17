import SwiftUI

struct DoSomethingBetterView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    @State private var showingBreathing = false
    @State private var showingQuickCapture = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
                        // Editorial Header
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Intentional Alternatives")
                                .font(.system(size: 28, weight: .bold, design: .serif))
                                .foregroundColor(Color.clTextPrimary)
                            
                            Text("Conscious, rewarding paths away from passive consumption.")
                                .font(.subheadline)
                                .foregroundColor(Color.clTextSecondary)
                        }
                        .padding(.top, 8)
                        
                        // HERO BENTO: 1-Minute Box Breathing with Animated Waveform
                        boxBreathingHeroCard
                        
                        // ASYMMETRIC BENTO GRID
                        HStack(alignment: .top, spacing: 14) {
                            // Left Column
                            VStack(spacing: 14) {
                                journalBentoCard
                                appleBooksBentoCard
                            }
                            
                            // Right Column
                            VStack(spacing: 14) {
                                writeNoteCard
                                quickCaptureCard
                            }
                        }
                        
                        Spacer(minLength: 30)
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Alternative Paths")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                        .foregroundColor(Color.clTextSecondary)
                }
            }
            .fullScreenCover(isPresented: $showingBreathing) {
                BreathingExerciseView()
            }
            .sheet(isPresented: $showingQuickCapture) {
                AddEntryView {
                    appState.recordAlternativeChoice()
                    appState.dismissInterception()
                }
            }
        }
    }
    
    // MARK: - Hero Box Breathing Card
    
    private var boxBreathingHeroCard: some View {
        Button(action: {
            HapticManager.medium()
            showingBreathing = true
        }) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: "wind")
                            .font(.caption)
                            .foregroundColor(.white)
                        Text("NERVOUS SYSTEM RESET")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .tracking(1.4)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    
                    Spacer()
                    
                    Text("1 MIN")
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color.white.opacity(0.22))
                        .clipShape(Capsule())
                }
                
                // Animated Rhythmic Waveform
                WaveformVisualizer()
                    .frame(height: 48)
                
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Box Breathing (4-4-4-4)")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Inhale • Hold • Exhale • Hold")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.85))
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Text("Start Session")
                            .font(.caption)
                            .fontWeight(.bold)
                        Image(systemName: "play.fill")
                            .font(.caption2)
                    }
                    .foregroundColor(Color.clTeal)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color.white)
                    .clipShape(Capsule())
                    .shadow(color: Color.black.opacity(0.1), radius: 6, y: 2)
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(CLGradients.breezeTeal)
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: Color.clTeal.opacity(0.35), radius: 14, x: 0, y: 6)
        }
        .buttonStyle(.clBounce)
    }
    
    // MARK: - Micro-journal Card (Violet)
    
    private var journalBentoCard: some View {
        Button(action: {
            HapticManager.light()
            appState.recordAlternativeChoice()
            dismiss()
            appState.dismissInterception()
            appState.selectedTab = .journal
        }) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Micro-journal")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)

                Text("What are you feeling?")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(18)
            .frame(maxWidth: .infinity, minHeight: 112, alignment: .topLeading)
            .background(Color.clViolet)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .buttonStyle(.clBounce)
    }
    
    // MARK: - Reading Card (Coral)
    
    private var appleBooksBentoCard: some View {
        Button(action: {
            HapticManager.light()
            appState.recordAlternativeChoice()
            dismiss()
            appState.openExternalApp(scheme: AppSchemes.appleBooks)
        }) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Read a page")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)

                Text("Return to a book")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(18)
            .frame(maxWidth: .infinity, minHeight: 112, alignment: .topLeading)
            .background(Color.clSunset)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .buttonStyle(.clBounce)
    }
    
    // MARK: - Write a Note Card (Blue)
    
    private var writeNoteCard: some View {
        Button(action: {
            HapticManager.light()
            appState.recordAlternativeChoice()
            dismiss()
            appState.openExternalApp(scheme: AppSchemes.appleNotes)
        }) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Write a note")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)

                Text("Capture a thought")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(18)
            .frame(maxWidth: .infinity, minHeight: 112, alignment: .topLeading)
            .background(Color.clCerulean)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .buttonStyle(.clBounce)
    }
    
    // MARK: - Quick Capture Card (Amber)
    
    private var quickCaptureCard: some View {
        Button(action: {
            HapticManager.light()
            showingQuickCapture = true
        }) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Quick capture")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)

                Text("Save for later")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(18)
            .frame(maxWidth: .infinity, minHeight: 112, alignment: .topLeading)
            .background(Color.clMarigold)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .buttonStyle(.clBounce)
    }
}

// MARK: - Animated Waveform Subview

struct WaveformVisualizer: View {
    @State private var phase: CGFloat = 0
    
    private let barCount = 18
    private let heights: [CGFloat] = [12, 18, 28, 42, 34, 46, 26, 38, 44, 30, 48, 36, 24, 40, 28, 20, 16, 12]
    
    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<barCount, id: \.self) { index in
                let baseHeight = heights[index % heights.count]
                RoundedRectangle(cornerRadius: 3)
                    .fill(Color.white.opacity(0.9))
                    .frame(width: 4, height: max(8, baseHeight * (0.6 + 0.4 * sin(phase + Double(index) * 0.4))))
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true)) {
                phase = .pi * 2
            }
        }
    }
}
