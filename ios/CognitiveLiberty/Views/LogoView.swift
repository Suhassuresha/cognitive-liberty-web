import SwiftUI

/// Compact brand mark for places where the full logo would compete with content.
struct CognitiveLibertyMark: View {
    var size: CGFloat = 34

    var body: some View {
        ZStack {
            Circle()
                .fill(Color.clSurface)
            Circle()
                .stroke(Color.clBorder.opacity(0.8), lineWidth: max(0.8, size * 0.025))
            Text("C")
                .font(.system(size: size * 0.68, weight: .medium, design: .serif))
                .foregroundColor(Color.clTextPrimary)
                .offset(y: -size * 0.015)
            Circle()
                .fill(Color.clTeal)
                .frame(width: size * 0.18, height: size * 0.18)
                .overlay(Circle().stroke(Color.clSurface, lineWidth: max(1, size * 0.045)))
                .offset(x: size * 0.30, y: size * 0.28)
        }
        .frame(width: size, height: size)
        .padding(size * 0.04)
        .accessibilityHidden(true)
    }
}

struct CognitiveLibertyLogo: View {
    var body: some View {
        ZStack {
            // Outer Glow
            Circle()
                .fill(Color.clViolet.opacity(0.1))
                .frame(width: 120, height: 120)
                .blur(radius: 20)

            // The Three Arcs of Liberty
            ZStack {
                // Arc 1: Stability (Violet)
                Circle()
                    .trim(from: 0.1, to: 0.6)
                    .stroke(Color.clViolet, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                    .frame(width: 80, height: 80)
                    .rotationEffect(.degrees(0))

                // Arc 2: Flow (Cerulean)
                Circle()
                    .trim(from: 0.4, to: 0.9)
                    .stroke(Color.clCerulean, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                    .frame(width: 80, height: 80)
                    .rotationEffect(.degrees(120))

                // Arc 3: Liberation (Sunset) - Offset slightly to show "Liberty"
                ZStack {
                    Circle()
                        .trim(from: 0.7, to: 1.0)
                        .stroke(Color.clSunset, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                    Circle()
                        .trim(from: 0.0, to: 0.2)
                        .stroke(Color.clSunset, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                }
                    .frame(width: 85, height: 85) // Slightly larger
                    .offset(x: 5, y: -5)
                    .rotationEffect(.degrees(240))
            }

            // Central Focus Point
            Circle()
                .fill(Color.clTextPrimary)
                .frame(width: 8, height: 8)
        }
        .frame(width: 150, height: 150)
    }
}

struct Logo_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Color.clBackground.ignoresSafeArea()
            CognitiveLibertyLogo()
        }
    }
}
