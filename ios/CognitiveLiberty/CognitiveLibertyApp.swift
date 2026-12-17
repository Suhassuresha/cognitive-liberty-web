import SwiftUI

@main
struct CognitiveLibertyApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
                .onOpenURL { url in
                    handleDeepLink(url)
                }
        }
    }

    private func handleDeepLink(_ url: URL) {
        // URL format: cognitiveliberty://checkin?app=instagram
        guard url.scheme?.lowercased() == "cognitiveliberty",
              url.host?.lowercased() == "checkin",
              let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let appParam = components.queryItems?.first(where: { $0.name == "app" })?.value
        else { return }

        let normalizedAppName = appParam.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !normalizedAppName.isEmpty,
              normalizedAppName.count <= 64,
              appState.monitoredApps.contains(where: { $0.name.lowercased() == normalizedAppName })
        else { return }

        appState.handleInterception(appName: normalizedAppName)
    }
}

struct RootView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ZStack {
            MainTabView()

            if appState.showInterception {
                InterceptionView()
                    .transition(.opacity.combined(with: .scale(scale: 0.95)))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .animation(.easeInOut(duration: 0.3), value: appState.showInterception)
    }
}
