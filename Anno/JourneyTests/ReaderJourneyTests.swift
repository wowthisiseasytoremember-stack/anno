import XCTest

// A new simulator, the installed app, and its actual offline collection.
// No screenshot-mode environment, fake clock, account or location permission.
final class ReaderJourneyTests: XCTestCase {
    @MainActor
    private func reveal(_ target: XCUIElement, in scroll: XCUIElement, attempts: Int = 6) {
        for _ in 0..<attempts {
            if target.exists && target.isHittable { return }
            scroll.swipeUp(velocity: .slow)
        }
        XCTAssertTrue(target.isHittable, "Unreachable: \(target)")
    }

    @MainActor
    func testReaderFromColdInstall() throws {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()
        let begin = app.buttons["welcome.begin"]
        XCTAssertTrue(begin.waitForExistence(timeout: 30))
        begin.tap()
        let sources = app.buttons["reading.sources"]
        XCTAssertTrue(sources.waitForExistence(timeout: 10))
        reveal(sources, in: app)
        sources.tap()
        let close = app.buttons["sources.close"]
        XCTAssertTrue(close.waitForExistence(timeout: 8))
        XCTAssertTrue(app.navigationBars["Sources"].exists)
        close.tap()

        app.tabBars.buttons["Calendar"].tap()
        let days = app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'calendar.day.'"))
        XCTAssertTrue(days.firstMatch.waitForExistence(timeout: 8))
        let chosen = try XCTUnwrap(days.allElementsBoundByIndex.first { !$0.isSelected && $0.isHittable })
        let key = String(chosen.identifier.dropFirst("calendar.day.".count))
        chosen.tap()
        let open = app.buttons["calendar.open"]
        reveal(open, in: app)
        open.tap()
        XCTAssertTrue(app.staticTexts["reading.date." + key].waitForExistence(timeout: 8))

        let expand = app.buttons["reading.expand"]
        reveal(expand, in: app)
        expand.tap()
        XCTAssertTrue(app.staticTexts["reading.body"].waitForExistence(timeout: 8))
        expand.tap()
        print("Read full entry \(key), opened sources and navigated from Calendar")

        app.tabBars.buttons["Map"].tap()
        let details = app.scrollViews["map.stations"].firstMatch
        XCTAssertTrue(details.waitForExistence(timeout: 10))
        let mark = app.buttons["station.mark"]
        reveal(mark, in: details, attempts: 18)
        mark.tap()
        XCTAssertTrue(app.buttons["station.visited"].waitForExistence(timeout: 8))
        XCTAssertFalse(app.alerts.firstMatch.exists)
        app.tabBars.buttons["Today"].tap()
        let vi = app.segmentedControls.buttons["VI"].firstMatch
        XCTAssertTrue(vi.waitForExistence(timeout: 8))
        vi.tap()
        XCTAssertTrue(app.tabBars.buttons["Bản đồ"].waitForExistence(timeout: 8))

        app.terminate()
        app.launch()
        let map = app.tabBars.buttons["Bản đồ"]
        XCTAssertTrue(map.waitForExistence(timeout: 15))
        XCTAssertFalse(begin.exists)
        map.tap()
        if !details.waitForExistence(timeout: 2) { app.buttons["map.details"].tap() }
        XCTAssertTrue(details.waitForExistence(timeout: 8))
        reveal(app.buttons["station.visited"], in: details, attempts: 18)
        print("Manual check-in and language persisted on relaunch with no sign-in or GPS")
    }
}
