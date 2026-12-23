import UIKit
import XCTest
@testable import Theseus

final class VisualEffectFallbackTests: XCTestCase {
    func testShadowFollowsANewCornerRadiusWithoutAResize() {
        let glass = VisualEffectFallbackView()
        glass.frame = CGRect(x: 0, y: 0, width: 200, height: 60)
        glass.layoutIfNeeded()
        let before = glass.layer.shadowPath

        glass.cornerRadius = 4
        XCTAssertEqual(glass.layer.cornerRadius, 4)
        XCTAssertNotEqual(glass.layer.shadowPath, before)
        XCTAssertEqual(glass.layer.shadowPath, UIBezierPath(roundedRect: glass.bounds, cornerRadius: 4).cgPath)
    }

    func testPillRadiusStopsAtHalfTheShortSide() {
        let glass = VisualEffectFallbackView()
        glass.frame = CGRect(x: 0, y: 0, width: 200, height: 60)
        glass.configure(with: TheseusConfiguration(shape: .pill))
        glass.layoutIfNeeded()
        XCTAssertEqual(glass.layer.cornerRadius, 30)

        glass.frame.size.height = 40
        glass.layoutIfNeeded()
        XCTAssertEqual(glass.layer.cornerRadius, 20)
    }
}
