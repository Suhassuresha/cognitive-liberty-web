import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 32) {
                        // Top Header / Logo Section
                        VStack(spacing: 16) {
                            Text("About")
                                .font(.system(size: 28, weight: .regular, design: .serif))
                                .foregroundColor(Color.clTextPrimary)
                                .frame(maxWidth: .infinity, alignment: .leading)

                            Text("The right to your own attention.")
                                .font(.footnote)
                                .foregroundColor(Color.clTextSecondary)
                                .frame(maxWidth: .infinity, alignment: .leading)

                            ZStack {
                                Circle()
                                    .fill(CLGradients.journeyOrb)
                                    .frame(width: 104, height: 104)
                                Circle()
                                    .stroke(Color.white.opacity(0.9), style: StrokeStyle(lineWidth: 3, dash: [1, 3]))
                                    .frame(width: 30, height: 30)
                            }
                            .padding(.top, 12)
                        }
                        .padding(.top, 40)

                        // Philosophy Section
                        VStack(alignment: .leading, spacing: 16) {
                            Text("The Philosophy")
                                .font(.headline)
                                .foregroundColor(Color.clTextPrimary)

                            Text("Cognitive Liberty is the right of each person to control their own mental processes, cognition, and consciousness.")
                                .font(.subheadline)
                                .foregroundColor(Color.clTextSecondary)
                                .lineSpacing(4)
                                .italic()

                        }
                        .padding(24)
                        .clCard()

                        // App Icon Instructions
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "paintbrush.fill")
                                    .foregroundColor(Color.clSunset)
                                Text("Design Note")
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundColor(Color.clTextSecondary)
                            }

                            Text("Three arcs: stability, flow, liberation.")
                                .font(.footnote)
                                .foregroundColor(Color.clTextTertiary)
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.clBackgroundAlt.opacity(0.5))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                        Spacer(minLength: 40)

                        Button(action: {
                            HapticManager.success()
                            dismiss()
                        }) {
                            Text("Return to Focus")
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.clTextPrimary)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.clBounce)
                        .padding(.horizontal, 40)
                        .padding(.bottom, 20)
                    }
                    .padding(.horizontal, 24)
                }
            }
            .navigationBarHidden(true)
        }
    }
}
