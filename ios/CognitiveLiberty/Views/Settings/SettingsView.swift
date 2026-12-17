import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingShortcutGuide = false
    @State private var showingAbout = false
    @State private var showingFutureSelf = false
    @State private var showingMindfulInterruption = false
    @State private var showingAppLimits = false
    @State private var selectedAppForEdit: MonitoredApp? = nil

    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 14) {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("YOUR ATTENTION, YOUR RULES")
                                .font(.caption2.weight(.bold))
                                .tracking(1.3)
                                .foregroundColor(Color.clSunset)
                            Text("Rules & Settings")
                                .font(.system(.largeTitle, design: .serif, weight: .regular))
                                .foregroundColor(Color.clTextPrimary)
                            Text("Shape a gentler relationship with apps.")
                                .font(.footnote)
                                .foregroundColor(Color.clTextSecondary)
                        }
                        .padding(.top, 8)
                        .padding(.bottom, 8)

                        settingsLink(title: "Mindful interruption", subtitle: "Edit which apps invite a moment.", color: .clEmerald, status: appState.monitoredApps.isEmpty ? "Inactive" : "Active") {
                            showingMindfulInterruption = true
                        }
                        settingsLink(title: "App limits", subtitle: "Set a thoughtful daily boundary.", color: .clSunset) {
                            showingAppLimits = true
                        }
                        settingsLink(title: "Shortcuts guide", subtitle: "Build your own mindful pause.", color: .clCerulean) {
                            showingShortcutGuide = true
                        }
                        settingsLink(title: "Future self vision", subtitle: "Keep your compass close.", color: .clViolet) {
                            showingFutureSelf = true
                        }

                        VStack(alignment: .leading, spacing: 10) {
                            Text("COGNITIVE SOVEREIGNTY")
                                .font(.caption2.weight(.bold))
                                .tracking(1.3)
                                .foregroundColor(Color.clTextSecondary)
                            Text("Your data is stored on this iPhone and isn’t sent to our servers. iOS backups may include app data based on your backup settings.")
                                .font(.footnote)
                                .foregroundColor(Color.clTextSecondary)
                                .lineSpacing(4)
                        }
                        .padding(18)
                        .clCard(cornerRadius: 18)

                        Button {
                            showingAbout = true
                        } label: {
                            HStack {
                                Text("About Cognitive Liberty")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundColor(Color.clTextPrimary)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption.weight(.semibold))
                                    .foregroundColor(Color.clTextTertiary)
                            }
                            .padding(16)
                            .clCard(cornerRadius: 18)
                        }
                        .buttonStyle(.clBounce)

                        Spacer(minLength: 24)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingShortcutGuide) { ShortcutsGuideView() }
            .sheet(isPresented: $showingAbout) { AboutView() }
            .sheet(isPresented: $showingFutureSelf) { EditFutureSelfView() }
            .sheet(isPresented: $showingMindfulInterruption) {
                MonitoredAppsListView(title: "Mindful interruption")
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showingAppLimits) {
                MonitoredAppsListView(title: "App Limits")
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
        }
    }

    private func settingsLink(title: String, subtitle: String, color: Color, status: String? = nil, action: @escaping () -> Void) -> some View {
        Button(action: {
            HapticManager.light()
            action()
        }) {
            VStack(spacing: 10) {
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 8) {
                            Text(title)
                                .font(.subheadline.weight(.semibold))
                                .foregroundColor(Color.clTextPrimary)
                            if let status {
                                Text(status)
                                    .font(.caption2.weight(.semibold))
                                    .foregroundColor(Color.clEmerald)
                                    .padding(.horizontal, 7)
                                    .padding(.vertical, 3)
                                    .background(Color.clEmerald.opacity(0.1), in: Capsule())
                            }
                        }
                        Text(subtitle)
                            .font(.caption)
                            .foregroundColor(Color.clTextSecondary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundColor(Color.clTextTertiary)
                }
            }
            .padding(14)
            .clCard(cornerRadius: 18)
        }
        .buttonStyle(.clBounce)
    }

    private var shortcutSetupBanner: some View {
        Button(action: {
            HapticManager.light()
            showingShortcutGuide = true
        }) {
            HStack(spacing: 16) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(CLGradients.sunset)
                        .frame(width: 48, height: 48)

                    Image(systemName: "bolt.badge.clock.fill")
                        .font(.system(size: 22))
                        .foregroundColor(.white)
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text("iOS Shortcuts Setup Guide")
                        .font(.headline)
                        .foregroundColor(Color.clTextPrimary)

                    Text("3-minute guide to intercept Instagram, YouTube, etc.")
                        .font(.caption)
                        .foregroundColor(Color.clTextSecondary)
                        .lineLimit(2)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color.clSunset)
            }
            .padding(18)
            .clCard(cornerRadius: 20)
        }
        .buttonStyle(.clBounce)
    }

    private func monitoredAppCard(app: MonitoredApp) -> some View {
        Button(action: {
            HapticManager.light()
            selectedAppForEdit = app
        }) {
            HStack(spacing: 14) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(AppSchemes.displayName(for: app.name))
                        .font(.headline)
                        .foregroundColor(Color.clTextPrimary)

                    HStack(spacing: 8) {
                        Text("\(app.dailyFreeOpens) free opens/day")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(Color.clSunset)

                        Text("•")
                            .foregroundColor(Color.clTextTertiary)

                        Text("\(app.cooldownMinutes)m cooldown")
                            .font(.caption)
                            .foregroundColor(Color.clTextSecondary)
                    }
                }

                Spacer()

                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 15))
                    .foregroundColor(Color.clCerulean)
                    .padding(8)
                    .background(Color.clCerulean.opacity(0.1))
                    .clipShape(Circle())
                }
                .padding(16)
                .clCard(cornerRadius: 18)
        }
        .buttonStyle(.clBounce)
    }
}

struct EditAppLimitsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState

    @State var app: MonitoredApp

    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()

                ScrollView(showsIndicators: false) {
                  VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("A BOUNDARY YOU CHOOSE")
                            .font(.caption2.weight(.bold))
                            .tracking(1.3)
                            .foregroundColor(Color.clSunset)
                        Text("App Limits")
                            .font(.system(size: 28, weight: .regular, design: .serif))
                            .foregroundColor(Color.clTextPrimary)
                        Text("Set an intention before your daily limit.")
                            .font(.footnote)
                            .foregroundColor(Color.clTextSecondary)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(AppSchemes.displayName(for: app.name))
                                .font(.subheadline.weight(.semibold))
                                .foregroundColor(Color.clTextPrimary)
                            Spacer()
                            Text("ACTIVE")
                                .font(.caption2.weight(.semibold))
                                .foregroundColor(Color.clEmerald)
                        }
                        Text("Social · daily mindful pause")
                            .font(.caption)
                            .foregroundColor(Color.clTextSecondary)
                    }
                    .padding(14)
                    .clCard(cornerRadius: 18)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Daily Free Opens")
                            .font(.headline)
                            .foregroundColor(Color.clTextPrimary)

                        adjustmentControl(
                            value: $app.dailyFreeOpens,
                            range: 0...30,
                            step: 1,
                            unit: "opens",
                            controlName: "daily free opens",
                            accentColor: .clSunset
                        )

                        Text("Number of times you can open freely each day before Cognitive Liberty steps in with an alignment pause.")
                            .font(.caption)
                            .foregroundColor(Color.clTextSecondary)
                    }
                    .padding(18)
                    .clCard(cornerRadius: 18)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Continue Cooldown")
                            .font(.headline)
                            .foregroundColor(Color.clTextPrimary)

                        adjustmentControl(
                            value: $app.cooldownMinutes,
                            range: 5...180,
                            step: 5,
                            unit: "minutes",
                            controlName: "continue cooldown",
                            accentColor: .clCerulean
                        )

                        Text("After you consciously choose 'Continue', how long to wait before showing another check-in prompt.")
                            .font(.caption)
                            .foregroundColor(Color.clTextSecondary)
                    }
                    .padding(18)
                    .clCard(cornerRadius: 18)

                    Spacer(minLength: 16)
                  }
                  .padding(20)
                }
            }
            .navigationTitle("Configure Limits")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("‹ Back") { dismiss() }
                        .foregroundColor(Color.clTextSecondary)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save limit") {
                        appState.updateMonitoredApp(app)
                        HapticManager.success()
                        dismiss()
                    }
                    .fontWeight(.bold)
                    .foregroundColor(Color.clSunset)
                }
            }
        }
    }

    private func adjustmentControl(
        value: Binding<Int>,
        range: ClosedRange<Int>,
        step: Int,
        unit: String,
        controlName: String,
        accentColor: Color
    ) -> some View {
        HStack(spacing: 18) {
            Button {
                value.wrappedValue = max(range.lowerBound, value.wrappedValue - step)
            } label: {
                Image(systemName: "minus")
                    .font(.headline.weight(.semibold))
                    .foregroundColor(accentColor)
                    .frame(width: 48, height: 48)
                    .background(accentColor.opacity(0.12), in: Circle())
            }
            .disabled(value.wrappedValue <= range.lowerBound)
            .accessibilityLabel("Decrease \(controlName)")

            Text("\(value.wrappedValue) \(unit)")
                .font(.title3.weight(.bold))
                .foregroundColor(accentColor)
                .monospacedDigit()
                .contentTransition(.numericText())
                .frame(minWidth: 110)
                .multilineTextAlignment(.center)
                .accessibilityLabel("\(value.wrappedValue) \(unit)")

            Button {
                value.wrappedValue = min(range.upperBound, value.wrappedValue + step)
            } label: {
                Image(systemName: "plus")
                    .font(.headline.weight(.semibold))
                    .foregroundColor(accentColor)
                    .frame(width: 48, height: 48)
                    .background(accentColor.opacity(0.12), in: Circle())
            }
            .disabled(value.wrappedValue >= range.upperBound)
            .accessibilityLabel("Increase \(controlName)")
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
        .animation(.snappy(duration: 0.18), value: value.wrappedValue)
    }
}

struct ShortcutsGuideView: View {
    @Environment(\.dismiss) var dismiss
    @State private var copiedValue: String?

    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Shortcuts Guide")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(Color.clTextPrimary)

                            Text("Choose a gentle way to pause.")
                                .font(.subheadline)
                                .foregroundColor(Color.clTextSecondary)
                        }

                        guideStepCard(number: "01", title: "Open Shortcuts", instruction: "Open the built-in 'Shortcuts' app on your iPhone, and tap the 'Automation' tab at the bottom.")
                        guideStepCard(number: "02", title: "Add automation", instruction: "Tap '+' (or 'New Automation'). Scroll down and select 'App'. Pick the app you want to monitor (e.g. Instagram).")
                        guideStepCard(number: "03", title: "Add your pause", instruction: "Select 'Is Opened'. Select 'Run Immediately' and turn off 'Notify When Run' so it launches instantly.")
                        guideStepCard(number: "04", title: "Prevent the return loop", instruction: "Before the Open URL action, add Get Clipboard, then If Clipboard is COGNITIVE_LIBERTY_SKIP:<app>. Tap Copy guard below and paste that app's marker into the If condition. Inside If, add Stop This Shortcut. The marker temporarily uses the clipboard and expires after 15 seconds.")
                        guideStepCard(number: "05", title: "Add 'Open URL' in Otherwise", instruction: "In the Otherwise branch, add Open URL. Tap Copy URL below and paste it into the action. Keep Open URL inside Otherwise so the automation stops when Cognitive Liberty returns you to the app.")

                        VStack(alignment: .leading, spacing: 14) {
                            Text("URL Schemes for Your Apps")
                                .font(.headline)
                                .foregroundColor(Color.clTextPrimary)

                            ForEach(AppSchemes.defaults, id: \.self) { scheme in
                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(scheme.displayName)
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                            .foregroundColor(Color.clTextPrimary)
                                        Text("cognitiveliberty://checkin?app=\(scheme.name)")
                                            .font(.caption2)
                                            .foregroundColor(Color.clTextSecondary)
                                        Text("Loop guard: \(AppState.shortcutBypassMarker(for: scheme.name))")
                                            .font(.system(size: 10, weight: .regular, design: .monospaced))
                                            .foregroundColor(Color.clTextTertiary)
                                            .textSelection(.enabled)
                                    }

                                    Spacer()

                                    VStack(spacing: 8) {
                                        let url = "cognitiveliberty://checkin?app=\(scheme.name)"
                                        let guardMarker = AppState.shortcutBypassMarker(for: scheme.name)

                                        Button {
                                            copyToClipboard(url)
                                        } label: {
                                            Label(copiedValue == url ? "Copied" : "Copy URL", systemImage: copiedValue == url ? "checkmark" : "link")
                                                .font(.caption2.weight(.semibold))
                                                .foregroundColor(Color.clCerulean)
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 6)
                                                .background(Color.clCerulean.opacity(0.1), in: Capsule())
                                        }
                                        .accessibilityLabel("Copy \(scheme.displayName) automation URL")

                                        Button {
                                            copyToClipboard(guardMarker)
                                        } label: {
                                            Label(copiedValue == guardMarker ? "Copied" : "Copy guard", systemImage: copiedValue == guardMarker ? "checkmark" : "doc.on.doc")
                                                .font(.caption2.weight(.semibold))
                                                .foregroundColor(Color.clViolet)
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 6)
                                                .background(Color.clViolet.opacity(0.1), in: Capsule())
                                        }
                                        .accessibilityLabel("Copy \(scheme.displayName) loop guard")
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                        .padding(18)
                        .clCard(cornerRadius: 18)

                        Spacer(minLength: 30)
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Setup Guide")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Got it") { dismiss() }
                        .fontWeight(.bold)
                        .foregroundColor(Color.clSunset)
                }
            }
        }
    }

    private func copyToClipboard(_ value: String) {
        UIPasteboard.general.string = value
        copiedValue = value
        HapticManager.success()
    }

    private func guideStepCard(number: String, title: String, instruction: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Text(number)
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(width: 28, height: 28)
                .background(Color.clTextPrimary)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(Color.clTextPrimary)

                Text(instruction)
                    .font(.footnote)
                    .foregroundColor(Color.clTextSecondary)
                    .lineSpacing(2)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .clCard(cornerRadius: 18)
    }
}

struct MonitoredAppsListView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var appState: AppState
    @State private var selectedApp: MonitoredApp?

    let title: String

    var body: some View {
        NavigationStack {
            ZStack {
                CLAuraBackground()
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 14) {
                        VStack(alignment: .leading, spacing: 5) {
                            Text(title == "App Limits" ? "A BOUNDARY YOU CHOOSE" : "MINDFUL INTERRUPTIONS")
                                .font(.caption2.weight(.bold))
                                .tracking(1.3)
                                .foregroundColor(Color.clSunset)
                            Text(title)
                                .font(.system(size: 28, weight: .regular, design: .serif))
                                .foregroundColor(Color.clTextPrimary)
                            Text(title == "App Limits" ? "Set an intention before your daily limit." : "Choose which apps invite a mindful pause.")
                                .font(.footnote)
                                .foregroundColor(Color.clTextSecondary)
                        }
                        .padding(.top, 8)

                        ForEach(appState.monitoredApps) { app in
                            Button {
                                selectedApp = app
                            } label: {
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack {
                                        Text(AppSchemes.displayName(for: app.name))
                                            .font(.subheadline.weight(.semibold))
                                            .foregroundColor(Color.clTextPrimary)
                                        Spacer()
                                        Text("ACTIVE")
                                            .font(.caption2.weight(.semibold))
                                            .foregroundColor(Color.clEmerald)
                                    }
                                    Text("Social · daily mindful pause")
                                        .font(.caption)
                                        .foregroundColor(Color.clTextSecondary)
                                }
                                .padding(14)
                                .clCard(cornerRadius: 18)
                            }
                            .buttonStyle(.clBounce)
                        }
                        Spacer(minLength: 40)
                    }
                    .padding(20)
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .sheet(item: $selectedApp) { app in
                EditAppLimitsView(app: app)
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
        }
    }
}

