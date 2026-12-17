import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        TabView(selection: $appState.selectedTab) {
            GoalsView()
                .safeAreaInset(edge: .bottom, spacing: 0) { tabBarClearance }
                .tag(AppState.Tab.home)

            InsightsView()
                .safeAreaInset(edge: .bottom, spacing: 0) { tabBarClearance }
                .tag(AppState.Tab.insights)

            JournalView()
                .safeAreaInset(edge: .bottom, spacing: 0) { tabBarClearance }
                .tag(AppState.Tab.journal)

            SettingsView()
                .safeAreaInset(edge: .bottom, spacing: 0) { tabBarClearance }
                .tag(AppState.Tab.settings)
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .animation(.easeInOut(duration: 0.22), value: appState.selectedTab)
        .overlay(alignment: .bottom) {
            customTabBar
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 8)
                .background(Color.clBackground.ignoresSafeArea(edges: .bottom))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var tabBarClearance: some View {
        Color.clear
            .frame(height: 78)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }
    
    private var customTabBar: some View {
        HStack {
            tabButton(tab: .home, icon: "sun.max.fill", label: "Focus", accentColor: Color.clMarigold)
            tabButton(tab: .insights, icon: "chart.line.uptrend.xyaxis", label: "Journey", accentColor: Color.clCerulean)
            tabButton(tab: .journal, icon: "book.closed.fill", label: "Journal", accentColor: Color.clViolet)
            tabButton(tab: .settings, icon: "slider.horizontal.3", label: "Rules", accentColor: Color.clEmerald)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(Color.clBackground.opacity(0.96).background(.ultraThinMaterial))
        .clipShape(Capsule())
        .overlay(
            Capsule()
                .stroke(Color.clBorderSubtle, lineWidth: 1)
        )
        .shadow(color: Color(red: 180/255, green: 165/255, blue: 150/255).opacity(0.08), radius: 6, y: 2)
    }
    
    private func tabButton(tab: AppState.Tab, icon: String, label: String, accentColor: Color) -> some View {
        let isSelected = appState.selectedTab == tab
        
        return Button(action: {
            HapticManager.selection()
            withAnimation(.snappy(duration: 0.28)) {
                appState.selectedTab = tab
            }
        }) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: isSelected ? 19 : 17, weight: isSelected ? .semibold : .regular))
                    .foregroundColor(isSelected ? accentColor : Color.clTextSecondary)
                
                Text(label)
                    .font(.caption2.weight(isSelected ? .semibold : .medium))
                    .foregroundColor(isSelected ? Color.clTextPrimary : Color.clTextSecondary)
            }
            .frame(maxWidth: .infinity, minHeight: 46)
            .background(isSelected ? accentColor.opacity(0.11) : Color.clear, in: Capsule())
        }
        .buttonStyle(.plain)
    }
}
