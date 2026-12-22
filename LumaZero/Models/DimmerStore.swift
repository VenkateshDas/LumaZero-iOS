import Foundation
import SwiftUI
import UIKit

@MainActor
final class DimmerStore: ObservableObject {
    static let shared = DimmerStore()

    @Published var isEnabled: Bool {
        didSet {
            defaults.set(isEnabled, forKey: Keys.isEnabled)
            syncSystemBrightness()
        }
    }

    @Published var dimLevel: Double {
        didSet {
            defaults.set(dimLevel, forKey: Keys.dimLevel)
        }
    }

    @Published var warmthLevel: Double {
        didSet {
            defaults.set(warmthLevel, forKey: Keys.warmthLevel)
        }
    }

    @Published var lowerSystemBrightness: Bool {
        didSet {
            defaults.set(lowerSystemBrightness, forKey: Keys.lowerSystemBrightness)
            syncSystemBrightness()
        }
    }

    @Published var shakeToRescue: Bool {
        didSet {
            defaults.set(shakeToRescue, forKey: Keys.shakeToRescue)
        }
    }

    @Published var activePresetId: String? {
        didSet {
            defaults.set(activePresetId, forKey: Keys.activePresetId)
        }
    }

    private let defaults = UserDefaults.standard
    private var savedBrightness: CGFloat?

    private enum Keys {
        static let isEnabled = "lumazero.isEnabled"
        static let dimLevel = "lumazero.dimLevel"
        static let warmthLevel = "lumazero.warmthLevel"
        static let lowerSystemBrightness = "lumazero.lowerSystemBrightness"
        static let shakeToRescue = "lumazero.shakeToRescue"
        static let activePresetId = "lumazero.activePresetId"
    }

    private init() {
        self.isEnabled = defaults.bool(forKey: Keys.isEnabled)
        self.dimLevel = defaults.object(forKey: Keys.dimLevel) as? Double ?? 0.45
        self.warmthLevel = defaults.object(forKey: Keys.warmthLevel) as? Double ?? 0.50
        self.lowerSystemBrightness = defaults.object(forKey: Keys.lowerSystemBrightness) as? Bool ?? true
        self.shakeToRescue = defaults.object(forKey: Keys.shakeToRescue) as? Bool ?? true
        self.activePresetId = defaults.string(forKey: Keys.activePresetId)
    }

    var appearance: OverlayAppearance {
        DimmerMath.computeOverlayAppearance(dimLevel: dimLevel, warmthLevel: warmthLevel)
    }

    var kelvin: Int {
        DimmerMath.warmthToKelvin(warmthLevel)
    }

    func applyPreset(_ preset: DimmerPreset) {
        dimLevel = preset.dimLevel
        warmthLevel = preset.warmthLevel
        activePresetId = preset.id
        isEnabled = true
    }

    func handleShakeRescue() {
        guard shakeToRescue, isEnabled else { return }
        isEnabled = false
    }

    func restoreBrightnessIfNeeded() {
        if let saved = savedBrightness {
            UIScreen.main.brightness = saved
            savedBrightness = nil
        }
    }

    private func syncSystemBrightness() {
        if isEnabled && lowerSystemBrightness {
            if savedBrightness == nil {
                savedBrightness = UIScreen.main.brightness
            }
            UIScreen.main.brightness = 0.0
        } else {
            restoreBrightnessIfNeeded()
        }
    }
}
