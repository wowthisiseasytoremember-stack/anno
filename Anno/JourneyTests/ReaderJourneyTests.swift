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
        let english = app.buttons["language.EN"].firstMatch
        let vi = app.buttons["language.VI"].firstMatch
        XCTAssertTrue(vi.isSelected)
        english.tap()
        XCTAssertTrue(english.isSelected)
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

        app.tabBars.buttons["Pilgrimage"].tap()
        let details = app.scrollViews["map.stations"].firstMatch
        XCTAssertTrue(details.waitForExistence(timeout: 10))
        let mark = app.buttons["station.mark"]
        reveal(mark, in: details, attempts: 18)
        mark.tap()
        XCTAssertTrue(app.buttons["station.visited"].waitForExistence(timeout: 8))
        XCTAssertFalse(app.alerts.firstMatch.exists)
        app.tabBars.buttons["Today"].tap()
        XCTAssertTrue(vi.waitForExistence(timeout: 8))
        for _ in 0..<6 where !vi.isHittable { app.swipeDown() }
        vi.tap()
        XCTAssertTrue(app.tabBars.buttons["Hành hương"].waitForExistence(timeout: 8))

        app.terminate()
        app.launch()
        let map = app.tabBars.buttons["Hành hương"]
        XCTAssertTrue(map.waitForExistence(timeout: 15))
        XCTAssertFalse(begin.exists)
        map.tap()
        XCTAssertTrue(details.waitForExistence(timeout: 8))
        reveal(app.buttons["station.visited"], in: details, attempts: 18)
        print("Manual check-in and language persisted on relaunch with no sign-in or GPS")
        let next = app.buttons["pilgrimage.next"]
        reveal(next, in: details)
        next.tap()
        XCTAssertTrue(app.staticTexts["pilgrimage.stop.2"].waitForExistence(timeout: 8))

        // A second visit to the welcome sheet at a true accessibility category.
        // Launch overrides are scoped to this process, not a production bypass.
        app.terminate()
        app.launchArguments = ["-settings.hasSeenWelcome", "NO",
                               "-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityL"]
        app.launch()
        let walk = app.buttons["welcome.pilgrimage"]
        XCTAssertTrue(walk.waitForExistence(timeout: 15))
        XCTAssertTrue(vi.isSelected)
        XCTAssertGreaterThan(english.frame.minY, vi.frame.minY, "Large type should stack the choices")
        reveal(walk, in: app)
        walk.tap()
        XCTAssertTrue(details.waitForExistence(timeout: 8))
        reveal(app.buttons["station.visited"], in: details)
        XCTAssertFalse(app.alerts.firstMatch.exists)
        app.tabBars.buttons["Hôm nay"].tap()
        let alternate = app.buttons["reading.alternate"]
        if alternate.waitForExistence(timeout: 3) {
            reveal(alternate, in: app)
            alternate.tap()
            XCTAssertTrue(app.staticTexts["Ngày đã chọn"].waitForExistence(timeout: 8))
            XCTAssertFalse(app.buttons["reading.alternate"].exists)
        }
        reveal(expand, in: app, attempts: 18)
        expand.tap()
        XCTAssertTrue(app.staticTexts["reading.body"].waitForExistence(timeout: 8))
        print("Vietnamese accessibility text: direct pilgrimage, manual status and reading expansion")
    }
}
