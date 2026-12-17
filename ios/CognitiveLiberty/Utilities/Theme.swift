import SwiftUI

// MARK: - Aesthetic Colorful Light Design System

extension Color {
    // Pearl & Porcelain Canvas
    static let clBackground = Color(red: 250/255, green: 249/255, blue: 246/255) // #FAF9F6
    static let clBackgroundAlt = Color(red: 245/255, green: 243/255, blue: 238/255)
    static let clSurface = Color.white
    static let clSurfaceElevated = Color.white
    
    // Crisp Editorial Typography
    static let clTextPrimary = Color(red: 28/255, green: 26/255, blue: 24/255) // #1C1A18
    static let clTextSecondary = Color(red: 120/255, green: 113/255, blue: 108/255)
    static let clTextTertiary = Color(red: 168/255, green: 162/255, blue: 158/255)
    
    // Aesthetic Curated Color Pops
    static let clSunset = Color(red: 255/255, green: 120/255, blue: 73/255)   // #FF7849 (Coral Sunset)
    static let clPeach = Color(red: 255/255, green: 158/255, blue: 100/255)  // #FF9E64 (Warm Apricot)
    static let clMarigold = Color(red: 245/255, green: 158/255, blue: 11/255)// #F59E0B (Honey Amber)
    static let clCerulean = Color(red: 59/255, green: 130/255, blue: 246/255)// #3B82F6 (Electric Blue)
    static let clCyan = Color(red: 6/255, green: 182/255, blue: 212/255)     // #06B6D4 (Cyan Horizon)
    static let clEmerald = Color(red: 16/255, green: 185/255, blue: 129/255) // #10B981 (Matcha Green)
    static let clViolet = Color(red: 139/255, green: 92/255, blue: 246/255)  // #8B5CF6 (Twilight Purple)
    static let clTeal = Color(red: 20/255, green: 184/255, blue: 166/255)    // #14B8A6 (Cyan Teal)
    static let clLavender = Color(red: 230/255, green: 230/255, blue: 250/255) // #E6E6FA (Soft Lavender)
    static let clSage = Color(red: 178/255, green: 189/255, blue: 161/255)     // #B2BDA1 (Quiet Sage)

    // Aliases for compatibility
    static let clHoney = clMarigold
    static let clGold = clMarigold

    static let clGoldLight = Color(red: 254/255, green: 228/255, blue: 140/255)
    static let clAmber = clSunset
    static let clSuccess = clEmerald
    static let clWarning = clSunset
    
    // Borders & Hairlines
    static let clBorder = Color(red: 232/255, green: 228/255, blue: 221/255)
    static let clBorderSubtle = Color(red: 240/255, green: 238/255, blue: 233/255)
    static let clGoldBorder = clMarigold.opacity(0.3)

}

// MARK: - Iridescent Gradients

struct CLGradients {
    static let background = LinearGradient(
        colors: [Color.clBackground, Color.clBackgroundAlt],
        startPoint: .top,
        endPoint: .bottom
    )
    
    // Sunset Apricot Intention Gradient
    static let sunset = LinearGradient(
        colors: [Color.clPeach, Color.clSunset],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    // Journey-Matched Iridescent Orb Gradient (Exact Match to Page 4 Progress)
    static let journeyOrb = LinearGradient(
        colors: [Color.clViolet, Color.clCerulean, Color.clCyan, Color.clSunset],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    // Journey Orb Rotating Angular Corona
    static let journeyAngular = AngularGradient(
        colors: [Color.clViolet, Color.clCerulean, Color.clCyan, Color.clMarigold, Color.clSunset, Color.clViolet],
        center: .center
    )
    
    // Legacy Iridescent Solar Orb (Sunset to Violet to Cerulean)
    static let iridescentOrb = journeyOrb
    
    // Journey Wave Progress Gradient
    static let journey = LinearGradient(
        colors: [Color.clViolet, Color.clCerulean, Color.clCyan, Color.clSunset],
        startPoint: .leading,
        endPoint: .trailing
    )
    
    // Bento Hub Gradients
    static let breezeTeal = LinearGradient(
        colors: [Color(red: 45/255, green: 212/255, blue: 191/255), Color.clTeal],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let violetJournal = LinearGradient(
        colors: [Color(red: 167/255, green: 139/255, blue: 250/255), Color.clViolet],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let amberBooks = LinearGradient(
        colors: [Color.clPeach, Color.clSunset],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let honeyNotes = LinearGradient(
        colors: [Color(red: 252/255, green: 211/255, blue: 77/255), Color.clMarigold],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    // Compatibility alias
    static let gold = sunset
}

// MARK: - Colorful Ambient Aura Background

struct CLAuraBackground: View {
    var body: some View {
        ZStack {
            CLGradients.background
                .ignoresSafeArea()
            RadialGradient(
                colors: [Color.clPeach.opacity(0.12), .clear],
                center: .topLeading,
                startRadius: 0,
                endRadius: 520
            )
            .ignoresSafeArea()
            RadialGradient(
                colors: [Color.clCerulean.opacity(0.055), .clear],
                center: .bottomTrailing,
                startRadius: 0,
                endRadius: 430
            )
            .ignoresSafeArea()
        }
    }
}

// MARK: - Clean Editorial Card Modifiers

struct CLCard: ViewModifier {
    var cornerRadius: CGFloat = 22

    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.clSurface)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.clBorder, lineWidth: 1)
            )
            .shadow(color: Color(red: 30/255, green: 25/255, blue: 20/255).opacity(0.035), radius: 10, x: 0, y: 3)
    }
}

extension View {
    func clCard(cornerRadius: CGFloat = 22) -> some View {
        modifier(CLCard(cornerRadius: cornerRadius))
    }
}

struct CLGlassCard: ViewModifier {
    var cornerRadius: CGFloat = 22
    var borderOpacity: Double = 0.8
    
    func body(content: Content) -> some View {
        content
            .background(Color.clSurface)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.clBorder.opacity(borderOpacity), lineWidth: 1)
            )
            .shadow(color: Color(red: 40/255, green: 30/255, blue: 20/255).opacity(0.05), radius: 14, x: 0, y: 6)
    }
}

struct CLBentoCard: ViewModifier {
    var cornerRadius: CGFloat = 24
    
    func body(content: Content) -> some View {
        content
            .background(Color.clSurfaceElevated)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.clBorder, lineWidth: 1)
            )
            .shadow(color: Color(red: 40/255, green: 30/255, blue: 20/255).opacity(0.06), radius: 16, x: 0, y: 8)
    }
}

extension View {
    func clGlassCard(cornerRadius: CGFloat = 22, borderOpacity: Double = 0.8) -> some View {
        self.modifier(CLGlassCard(cornerRadius: cornerRadius, borderOpacity: borderOpacity))
    }
    
    func clBentoCard(cornerRadius: CGFloat = 24) -> some View {
        self.modifier(CLBentoCard(cornerRadius: cornerRadius))
    }
}

// MARK: - Kinetic Bounce Button Style

struct CLBounceButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.985 : 1.0)
            .opacity(configuration.isPressed ? 0.94 : 1.0)
            .animation(
                reduceMotion ? nil : .spring(response: 0.24, dampingFraction: 0.8),
                value: configuration.isPressed
            )
    }
}

extension ButtonStyle where Self == CLBounceButtonStyle {
    static var clBounce: CLBounceButtonStyle { CLBounceButtonStyle() }
}

// MARK: - Haptic Feedback Helper

enum HapticManager {
    static func light() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.prepare()
        generator.impactOccurred()
    }
    
    static func medium() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred()
    }
    
    static func selection() {
        let generator = UISelectionFeedbackGenerator()
        generator.prepare()
        generator.selectionChanged()
    }
    
    static func success() {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(.success)
    }
    
    static func warning() {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(.warning)
    }
}
