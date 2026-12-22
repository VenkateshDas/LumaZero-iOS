import SwiftUI

struct DimmerPreset: Identifiable, Equatable, Hashable {
    let id: String
    let label: String
    let dimLevel: Double
    let warmthLevel: Double
}

struct OverlayAppearance: Equatable {
    let red: Double
    let green: Double
    let blue: Double
    let opacity: Double

    var swiftUIColor: Color {
        Color(red: red, green: green, blue: blue).opacity(opacity)
    }
}

enum DimmerMath {
    static let maxSafeOpacity: Double = 0.79

    static let presets: [DimmerPreset] = [
        DimmerPreset(id: "reading", label: "Reading", dimLevel: 0.30, warmthLevel: 0.35),
        DimmerPreset(id: "bedtime", label: "Bedtime", dimLevel: 0.55, warmthLevel: 0.65),
        DimmerPreset(id: "ultra_dark", label: "Ultra Dark", dimLevel: 0.85, warmthLevel: 0.40),
        DimmerPreset(id: "candlelight", label: "Candlelight", dimLevel: 0.45, warmthLevel: 0.95)
    ]

    static func computeOverlayAppearance(dimLevel: Double, warmthLevel: Double) -> OverlayAppearance {
        let dim = min(max(dimLevel, 0.0), 1.0)
        let warmth = min(max(warmthLevel, 0.0), 1.0)

        let dimAlpha = dim * maxSafeOpacity
        let warmthFloorAlpha = warmth * 0.28
        let finalAlpha = min(max(dimAlpha, warmthFloorAlpha), maxSafeOpacity)

        let warmthWeight = warmth * (1.0 - dim * 0.65)
        let r = min(max(warmthWeight, 0.0), 1.0)
        let g = min(max((115.0 / 255.0) * warmthWeight, 0.0), 1.0)
        let b = min(max((20.0 / 255.0) * warmthWeight, 0.0), 1.0)

        return OverlayAppearance(red: r, green: g, blue: b, opacity: finalAlpha)
    }

    static func warmthToKelvin(_ warmthLevel: Double) -> Int {
        let w = min(max(warmthLevel, 0.0), 1.0)
        return Int((6500.0 - w * (6500.0 - 1800.0)).rounded())
    }
}
