import UIKit
import XCTest
@testable import Theseus

final class TheseusViewTests: XCTestCase {
    func testMovingToAnotherParentCapturesTheNewParent() throws {
        let first = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 200))
        let second = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 200))
        let glass = TheseusView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))

        first.addSubview(glass)
        guard let renderer = glass.renderer else {
            throw XCTSkip("Metal rendering is not available here")
        }
        XCTAssertTrue(renderer.sourceView === first)

        second.addSubview(glass)
        XCTAssertTrue(glass.renderer?.sourceView === second)
    }

    func testMovingToAnotherParentKeepsAnExplicitSource() throws {
        let source = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 200))
        let first = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 200))
        let second = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 200))
        let glass = TheseusView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        glass.sourceView = source

        first.addSubview(glass)
        guard glass.renderer != nil else {
            throw XCTSkip("Metal rendering is not available here")
        }
        second.addSubview(glass)
        XCTAssertTrue(glass.renderer?.sourceView === source)
    }
}
