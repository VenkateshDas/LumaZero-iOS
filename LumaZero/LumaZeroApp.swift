import SwiftUI
import UIKit

@main
struct LumaZeroApp: App {
    @StateObject private var store = DimmerStore.shared
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ZStack {
                ContentView()
                    .environmentObject(store)
                    .preferredColorScheme(.dark)
                    .onReceive(NotificationCenter.default.publisher(for: UIDevice.deviceDidShakeNotification)) { _ in
                        store.handleShakeRescue()
                    }

                if store.isEnabled {
                    store.appearance.swiftUIColor
                        .ignoresSafeArea()
                        .allowsHitTesting(false)
                        .animation(.easeOut(duration: 0.12), value: store.dimLevel)
                        .animation(.easeOut(duration: 0.12), value: store.warmthLevel)
                }
            }
            .onChange(of: scenePhase) { newPhase in
                if newPhase == .background {
                    store.restoreBrightnessIfNeeded()
                }
            }
        }
    }
}

extension UIDevice {
    static let deviceDidShakeNotification = Notification.Name("lumazero.deviceDidShake")
}

extension UIWindow {
    open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            NotificationCenter.default.post(name: UIDevice.deviceDidShakeNotification, object: nil)
        }
        super.motionEnded(motion, with: event)
    }
}
