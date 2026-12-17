import SwiftUI
import Combine
import UIKit
import UniformTypeIdentifiers

/// Central app state managing interception flow and data persistence
class AppState: ObservableObject {
    static func shortcutBypassMarker(for appName: String) -> String {
        "COGNITIVE_LIBERTY_SKIP:\(appName.trimmingCharacters(in: .whitespacesAndNewlines).lowercased())"
    }

    // MARK: - Interception State
    @Published var showInterception = false
    @Published var interceptedAppName: String = ""
    @Published var selectedTab: Tab = .home
    @Published var dailyIntention: String = "I choose growth, presence, and deep work over passive comfort."
    
    // MARK: - Data
    @Published var goals: [Goal] = []
    @Published var futureSelf: FutureSelf = FutureSelf(statement: "", updatedAt: Date())
    @Published var monitoredApps: [MonitoredApp] = []
    @Published var interceptionLogs: [InterceptionLog] = []
    @Published var journalEntries: [JournalEntry] = []
    
    enum Tab: Int, CaseIterable {
        case home = 0
        case insights = 1
        case journal = 2
        case settings = 3
        
        static let goals = Tab.home
    }
    
    private let storage = StorageManager.shared
    
    init() {
        loadAll()
        if monitoredApps.isEmpty {
            seedDefaultApps()
        }
    }
    
    // MARK: - Deep Link Handling
    
    func handleInterception(appName: String) {
        let normalizedName = appName.lowercased()
        interceptedAppName = normalizedName

        guard let app = monitoredApps.first(where: { $0.name.lowercased() == normalizedName }) else {
            return
        }

        let todayCount = todayOpenCount(for: normalizedName)
        let inCooldown = isInCooldown(for: normalizedName, cooldownMinutes: app.cooldownMinutes)

        if todayCount < app.dailyFreeOpens || inCooldown {
            logInterception(appName: normalizedName, choice: .passthrough)
            redirectToApp(app: app)
        } else {
            showInterception = true
        }
    }
    
    private func redirectToApp(app: MonitoredApp) {
        openApp(urlScheme: app.urlScheme, targetAppName: app.name)
    }
    
    // MARK: - Interception Actions
    
    func goBack() {
        logInterception(appName: interceptedAppName, choice: .goBack)
        showInterception = false
    }
    
    func continueToApp() {
        logInterception(appName: interceptedAppName, choice: .continueToApp)
        showInterception = false
        
        let scheme = monitoredApps.first(where: { $0.name.lowercased() == interceptedAppName })?.urlScheme
            ?? AppSchemes.urlScheme(for: interceptedAppName)
        if let scheme { openApp(urlScheme: scheme, targetAppName: interceptedAppName) }
    }
    
    func recordAlternativeChoice() {
        logInterception(appName: interceptedAppName, choice: .doBetter)
    }
    
    func dismissInterception() {
        showInterception = false
    }
    
    // MARK: - App Opening
    
    func openApp(urlScheme: String, targetAppName: String) {
        let allowedSchemes = AppSchemes.defaults.compactMap { URL(string: $0.urlScheme)?.scheme?.lowercased() }
        guard let url = URL(string: urlScheme),
              let scheme = url.scheme?.lowercased(),
              allowedSchemes.contains(scheme)
        else { return }

        // The target app's Shortcuts "Is Opened" automation fires when we
        // return to it. Give the automation a short-lived, app-specific marker
        // so it can stop before reopening Cognitive Liberty.
        UIPasteboard.general.setItems(
            [[UTType.plainText.identifier: Self.shortcutBypassMarker(for: targetAppName)]],
            options: [.expirationDate: Date().addingTimeInterval(15)]
        )
        UIApplication.shared.open(url)
    }
    
    func openExternalApp(scheme: String) {
        showInterception = false
        let allowedSchemes = [AppSchemes.appleNotes, AppSchemes.appleBooks, AppSchemes.headspace, AppSchemes.calm]
            .compactMap { URL(string: $0)?.scheme?.lowercased() }
        guard let url = URL(string: scheme),
              let urlScheme = url.scheme?.lowercased(),
              allowedSchemes.contains(urlScheme)
        else { return }
        UIApplication.shared.open(url)
    }
    
    // MARK: - Counting & Cooldown
    
    func todayOpenCount(for appName: String) -> Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        return interceptionLogs.filter {
            $0.appName.lowercased() == appName.lowercased() &&
            $0.timestamp >= today &&
            ($0.choice == .passthrough || $0.choice == .continueToApp)
        }.count
    }
    
    func todayResistedCount(for appName: String? = nil) -> Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        return interceptionLogs.filter {
            $0.timestamp >= today &&
            ($0.choice == .goBack || $0.choice == .doBetter) &&
            (appName == nil || $0.appName.lowercased() == appName!.lowercased())
        }.count
    }
    
    func todayContinueCount(for appName: String) -> Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        return interceptionLogs.filter {
            $0.appName.lowercased() == appName.lowercased() &&
            $0.timestamp >= today &&
            $0.choice == .continueToApp
        }.count
    }
    
    // MARK: - Daily Intention & Affirmations
    
    static let curatedIntentions = [
        "I choose growth, presence, and deep work over passive comfort.",
        "My attention is my most sacred resource. I invest it with intention.",
        "Today, I create more than I consume.",
        "Clarity begins where mindless scrolling ends.",
        "Small conscious pauses build an unconquerable mind.",
        "I direct my focus toward what expands my future self."
    ]
    
    func shuffleDailyIntention() {
        if let random = Self.curatedIntentions.randomElement() {
            dailyIntention = random
        }
    }
    
    // MARK: - Insights Analytics
    
    var focusRatePercentage: Int {
        let total = interceptionLogs.filter { $0.choice != .passthrough }.count
        guard total > 0 else { return 0 }
        let refocused = interceptionLogs.filter { $0.choice == .goBack || $0.choice == .doBetter }.count
        return min(100, max(0, Int((Double(refocused) / Double(total)) * 100)))
    }

    var weeklyFocusRatePercentage: Int? {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        guard let weekStart = calendar.date(byAdding: .day, value: -6, to: today) else { return nil }
        let weekLogs = interceptionLogs.filter { $0.timestamp >= weekStart && $0.choice != .passthrough }
        guard !weekLogs.isEmpty else { return nil }
        let refocused = weekLogs.filter { $0.choice == .goBack || $0.choice == .doBetter }.count
        return Int((Double(refocused) / Double(weekLogs.count)) * 100)
    }
    
    var consecutiveStreakDays: Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        func hasActivity(on day: Date) -> Bool {
            guard let nextDay = calendar.date(byAdding: .day, value: 1, to: day) else { return false }
            return interceptionLogs.contains { $0.timestamp >= day && $0.timestamp < nextDay } ||
                   journalEntries.contains { $0.date >= day && $0.date < nextDay }
        }

        let startDay: Date
        if hasActivity(on: today) {
            startDay = today
        } else if let yesterday = calendar.date(byAdding: .day, value: -1, to: today), hasActivity(on: yesterday) {
            startDay = yesterday
        } else {
            return 0
        }

        var streak = 0
        var day = startDay
        while streak < 365 && hasActivity(on: day) {
            streak += 1
            guard let previousDay = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previousDay
        }
        return streak
    }
    
    struct DayStat: Identifiable {
        let id = UUID()
        let dayName: String
        let score: Double
    }
    
    var weeklyDayScores: [DayStat] {
        let calendar = Calendar.current
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE"
        
        return (0..<7).reversed().map { daysAgo in
            let date = calendar.date(byAdding: .day, value: -daysAgo, to: Date()) ?? Date()
            let start = calendar.startOfDay(for: date)
            let end = calendar.date(byAdding: .day, value: 1, to: start) ?? Date()
            
            let dayLogs = interceptionLogs.filter { $0.timestamp >= start && $0.timestamp < end && $0.choice != .passthrough }
            let dayJournals = journalEntries.filter { $0.date >= start && $0.date < end }
            
            var score = 0.0
            if !dayLogs.isEmpty {
                let refocused = dayLogs.filter { $0.choice == .goBack || $0.choice == .doBetter }.count
                score = Double(refocused) / Double(dayLogs.count)
            } else if !dayJournals.isEmpty {
                let avgAlignment = Double(dayJournals.map(\.alignment).reduce(0, +)) / Double(dayJournals.count * 5)
                score = avgAlignment
            }
            
            return DayStat(dayName: formatter.string(from: date), score: score)
        }
    }
    
    private func isInCooldown(for appName: String, cooldownMinutes: Int) -> Bool {
        let lastContinue = interceptionLogs
            .filter { $0.appName.lowercased() == appName.lowercased() && $0.choice == .continueToApp }
            .sorted { $0.timestamp > $1.timestamp }
            .first
        
        guard let last = lastContinue else { return false }
        let cooldownEnd = last.timestamp.addingTimeInterval(TimeInterval(cooldownMinutes * 60))
        return Date() < cooldownEnd
    }
    
    // MARK: - Logging
    
    func logInterception(appName: String, choice: InterceptionLog.Choice) {
        let log = InterceptionLog(
            id: UUID(),
            appName: appName,
            choice: choice,
            timestamp: Date()
        )
        interceptionLogs.append(log)
        storage.save(interceptionLogs, forKey: .interceptionLogs)
    }
    
    // MARK: - Goals CRUD
    
    func addGoal(_ goal: Goal) {
        goals.append(goal)
        storage.save(goals, forKey: .goals)
    }
    
    func updateGoal(_ goal: Goal) {
        if let index = goals.firstIndex(where: { $0.id == goal.id }) {
            goals[index] = goal
            storage.save(goals, forKey: .goals)
        }
    }
    
    func deleteGoal(at offsets: IndexSet) {
        let deletedWasPrimary = offsets.contains(where: { goals[$0].isPrimary })
        goals.remove(atOffsets: offsets)
        if deletedWasPrimary, !goals.isEmpty {
            goals[0].isPrimary = true
        }
        storage.save(goals, forKey: .goals)
    }
    
    func setPrimaryGoal(_ goal: Goal) {
        for i in goals.indices {
            goals[i].isPrimary = (goals[i].id == goal.id)
        }
        storage.save(goals, forKey: .goals)
    }
    
    var primaryGoal: Goal? {
        goals.first(where: { $0.isPrimary }) ?? goals.first
    }
    
    func saveFutureSelf() {
        futureSelf.updatedAt = Date()
        storage.save(futureSelf, forKey: .futureSelf)
    }
    
    // MARK: - Monitored Apps CRUD
    
    func updateMonitoredApp(_ app: MonitoredApp) {
        if let index = monitoredApps.firstIndex(where: { $0.id == app.id }) {
            monitoredApps[index] = app
            storage.save(monitoredApps, forKey: .monitoredApps)
        }
    }
    
    // MARK: - Journal CRUD
    
    func addJournalEntry(_ entry: JournalEntry) {
        journalEntries.insert(entry, at: 0)
        storage.save(journalEntries, forKey: .journalEntries)
    }
    
    func deleteJournalEntry(at offsets: IndexSet) {
        journalEntries.remove(atOffsets: offsets)
        storage.save(journalEntries, forKey: .journalEntries)
    }
    
    // MARK: - Persistence
    
    private func loadAll() {
        goals = storage.load(forKey: .goals) ?? []
        futureSelf = storage.load(forKey: .futureSelf) ?? FutureSelf(statement: "", updatedAt: Date())
        monitoredApps = storage.load(forKey: .monitoredApps) ?? []
        interceptionLogs = storage.load(forKey: .interceptionLogs) ?? []
        journalEntries = storage.load(forKey: .journalEntries) ?? []
    }
    
    private func seedDefaultApps() {
        monitoredApps = AppSchemes.defaults.map { scheme in
            MonitoredApp(
                id: UUID(),
                name: scheme.name,
                urlScheme: scheme.urlScheme,
                dailyFreeOpens: 3,
                cooldownMinutes: 30
            )
        }
        storage.save(monitoredApps, forKey: .monitoredApps)
    }
}
