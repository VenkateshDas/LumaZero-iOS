import XCTest
@testable import LumaZero

final class DimmerMathTests: XCTestCase {
    func testOverlayOpacityNeverExceedsSafeLimit() {
        let appearance = DimmerMath.computeOverlayAppearance(dimLevel: 1.0, warmthLevel: 1.0)
        XCTAssertLessThanOrEqual(appearance.opacity, DimmerMath.maxSafeOpacity)
    }

    func testZeroDimAndZeroWarmthProducesZeroOpacity() {
        let appearance = DimmerMath.computeOverlayAppearance(dimLevel: 0.0, warmthLevel: 0.0)
        XCTAssertEqual(appearance.opacity, 0.0, accuracy: 0.0001)
    }

    func testWarmthToKelvinBounds() {
        XCTAssertEqual(DimmerMath.warmthToKelvin(0.0), 6500)
        XCTAssertEqual(DimmerMath.warmthToKelvin(1.0), 1800)
    }
}
