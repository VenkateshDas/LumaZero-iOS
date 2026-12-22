import AppIntents

struct ToggleLumaZeroIntent: AppIntent {
    static var title: LocalizedStringResource = "Toggle LumaZero Dimmer"
    static var description = IntentDescription("Turns LumaZero sub-zero night mode on or off.")
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        DimmerStore.shared.isEnabled.toggle()
        return .result()
    }
}

struct LumaZeroShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: ToggleLumaZeroIntent(),
            phrases: [
                "Toggle \(.applicationName)",
                "Start night mode in \(.applicationName)"
            ],
            shortTitle: "Toggle LumaZero",
            systemImageName: "moon.fill"
        )
    }
}
