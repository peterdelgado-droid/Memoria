import XCTest
@testable import MemoriaCore

final class StoryTests: XCTestCase {
    func testBoundsAndReplay() {
        var s = StoryState()
        s.move(to: -1)
        XCTAssertEqual(s, StoryState())
        s.move(to: 2)
        s.move(to: 3)
        XCTAssertTrue(s.last)
        s.move(to: 0)
        XCTAssertEqual(s.page, 0)
    }
    func testNavigationClearsAndRejectsLateHint() {
        var s = StoryState()
        s.point(at: 1, expected: 0)
        XCTAssertEqual(s.mark, 1)
        s.move(to: 1)
        s.point(at: 1, expected: 1)
        XCTAssertNil(s.mark)
    }
    func testToggleAndDuplicate() {
        var s = StoryState()
        s.point(at: 2, expected: 0)
        s.point(at: 2, expected: 0)
        XCTAssertEqual(s.mark, 2)
        s.point(at: 2, expected: 1)
        XCTAssertNil(s.mark)
    }
}
