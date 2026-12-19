import XCTest
final class DisclosureTests:XCTestCase {
    private func goBack(_ app: XCUIApplication) {
        // On Duo the back button can be in the side toolbar.
        let back = app.buttons["BackButton"].firstMatch
        if back.exists { back.tap() }
        else { app.swipeRight() }
    }

    func testCollapsibleSections() {
        let app = XCUIApplication()
        app.launchArguments = ["sectionBanners"]
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let menu = app.buttons["Jump to section"]
        XCTAssertTrue(menu.waitForExistence(timeout:12))
        for (link, title, row) in [("Grade reviews","Grades below 70%","Mark reviewed"),
                                   ("Past due","Past due","Overdue essay"),
                                   ("No due date","No due date","Undated essay")] {
            menu.tap()
            app.buttons[link].tap()
            let banner = app.buttons.matching(NSPredicate(format:"label BEGINSWITH[c] %@",title)).firstMatch
            let item = app.buttons.matching(NSPredicate(format:"label CONTAINS %@",row)).firstMatch
            guard banner.waitForExistence(timeout:4), item.waitForExistence(timeout:4) else {
                XCTFail(app.debugDescription)
                return
            }
            banner.tap()
            XCTAssertTrue(item.waitForNonExistence(timeout:3))
            XCTAssertEqual(banner.value as? String,"Collapsed")
            banner.tap()
            XCTAssertTrue(item.waitForExistence(timeout:3))
            XCTAssertEqual(banner.value as? String,"Expanded")
        }
    }

    func testSlowCanvasSettings() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        XCTAssertTrue(app.buttons["Refresh"].waitForExistence(timeout:12))
        app.terminate()
        app.launchArguments = ["slowCanvas"]
        app.launch()
        XCTAssertTrue(app.buttons["Refreshing"].waitForExistence(timeout:8))
        let gear = app.buttons["Settings"]
        XCTAssertTrue(gear.isEnabled)
        gear.tap()
        let feedback = app.switches["Sync feedback"]
        for _ in 0..<5 where !feedback.exists || !feedback.isHittable { app.swipeUp() }
        XCTAssertTrue(feedback.isEnabled)
        feedback.coordinate(withNormalizedOffset:CGVector(dx:0.92,dy:0.5)).tap()
        let enabled = XCTNSPredicateExpectation(predicate:NSPredicate(format:"value == '1'"),object:feedback)
        XCTAssertEqual(XCTWaiter.wait(for:[enabled],timeout:3),.completed)
        let done = app.navigationBars.buttons["Done"]
        XCTAssertTrue(done.isEnabled)
        done.tap()
        XCTAssertTrue(app.buttons["Refreshing"].waitForExistence(timeout:4))
    }

    func testFeedback() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let feedback = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Assignment feedback'")).firstMatch
        guard feedback.waitForExistence(timeout:12) else { XCTFail(app.debugDescription); return }
        feedback.tap()
        if app.buttons["Sync feedback"].waitForExistence(timeout:3) { app.buttons["Sync feedback"].tap() }
        let message = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Excellent experiment'")).firstMatch
        let showRead = app.switches["Show read messages"]
        func toggleRead() {
            showRead.coordinate(withNormalizedOffset:CGVector(dx:0.92,dy:0.5)).tap()
        }
        XCTAssertTrue(app.staticTexts["All caught up"].waitForExistence(timeout:8))
        XCTAssertFalse(message.exists)
        toggleRead()
        guard message.waitForExistence(timeout:8) else { XCTFail(app.debugDescription); return }
        message.tap()
        XCTAssertTrue(app.staticTexts["Excellent experiment"].waitForExistence(timeout:5))
        XCTAssertTrue(app.staticTexts["Science lab"].exists)
        app.buttons["Mark as unread"].tap()
        let all = app.buttons["Mark all as read"]
        XCTAssertTrue(all.waitForExistence(timeout:5))
        XCTAssertTrue(all.isEnabled)
        XCTAssertTrue(message.label.contains("Unread"))
        toggleRead()
        message.tap()
        XCTAssertTrue(app.staticTexts["Excellent experiment"].waitForExistence(timeout:5))
        app.buttons["Mark as unread"].tap()
        all.tap()
        XCTAssertTrue(app.staticTexts["All caught up"].waitForExistence(timeout:5))
        XCTAssertFalse(message.exists)
        toggleRead()
        XCTAssertTrue(message.waitForExistence(timeout:5))
        XCTAssertFalse(message.label.contains("Unread"))
        app.buttons["Done"].tap()
        feedback.tap()
        XCTAssertTrue(app.staticTexts["All caught up"].waitForExistence(timeout:5))
        toggleRead()
        message.tap()
        app.buttons["Close feedback"].tap()
        app.buttons["Assignment calendar"].tap()
        guard app.buttons.matching(NSPredicate(format:"label CONTAINS 'All classes'")).firstMatch.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        let add = app.buttons["Add school date"]
        if add.exists {
            if !add.isHittable { app.swipeUp() }
            add.tap()
            let field = app.alerts.textFields.firstMatch
            field.tap()
            field.typeText("Field trip")
            app.alerts.buttons["Save"].tap()
        }
        XCTAssertTrue(app.buttons["Field trip"].waitForExistence(timeout:4))
        app.terminate()
        app.launchArguments = ["syntheticTap"]
        app.launch()
        XCTAssertTrue(app.staticTexts["Excellent experiment"].waitForExistence(timeout:10))
    }
    func testLocalWork() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let science = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(science.waitForExistence(timeout:12))
        science.tap()
        let add = app.buttons["Add local assignment"]
        if !add.isHittable { app.swipeUp() }
        add.tap()
        let name = app.textFields["Assignment name"]
        guard name.waitForExistence(timeout:4) else { XCTFail(app.debugDescription); return }
        name.tap()
        name.typeText("Extra project")
        let grade = app.textFields["Local score"]
        if !grade.isHittable { app.swipeUp() }
        grade.tap()
        grade.typeText("9.25")
        app.buttons["Save"].tap()
        let item = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Extra project'")).firstMatch
        app.swipeUp()
        guard item.waitForExistence(timeout:4) else { XCTFail(app.debugDescription); return }
        item.tap()
        XCTAssertTrue(app.navigationBars["Assignment"].waitForExistence(timeout:4))
        XCTAssertFalse(app.descendants(matching:.any)["Open in Canvas"].exists)
        app.buttons["Edit local assignment"].tap()
        XCTAssertEqual(grade.value as? String,"9.25")
        app.buttons["Delete assignment"].tap()
        app.buttons["Delete"].tap()
        XCTAssertTrue(item.waitForNonExistence(timeout:5))
    }
    func testModules() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let science = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(science.waitForExistence(timeout:12))
        science.tap()
        app.buttons["Class modules"].tap()
        let lab = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Science lab'")).firstMatch
        guard lab.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        lab.tap()
        XCTAssertTrue(app.navigationBars["Assignment"].waitForExistence(timeout:5))
        app.swipeUp()
        XCTAssertTrue(app.staticTexts["Bring a notebook"].waitForExistence(timeout:5))
        goBack(app)
        app.buttons["Lab instructions"].tap()
        XCTAssertTrue(app.staticTexts["Measure the water temperature."].waitForExistence(timeout:6))
    }
}

extension DisclosureTests {
    func testGradeChangeRoute() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        XCTAssertTrue(app.buttons["Assignment calendar"].waitForExistence(timeout:10))
        app.terminate()
        app.launchArguments = ["syntheticGrade"]
        app.launch()
        XCTAssertTrue(app.navigationBars["Assignment"].waitForExistence(timeout:12))
        XCTAssertTrue(app.staticTexts["Science lab"].exists)
        XCTAssertTrue(app.descendants(matching:.any)["Open in Canvas"].exists)
        XCTAssertTrue(app.buttons["Change grade"].exists)
        XCTAssertTrue(app.staticTexts["1 → 0"].exists)
        app.swipeUp()
        XCTAssertTrue(app.staticTexts["Bring a notebook"].waitForExistence(timeout:4))
    }
}
extension DisclosureTests {
    func testAdjustment() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let card = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(card.waitForExistence(timeout:12))
        XCTAssertTrue(card.label.contains("42.5%"),card.label)
        func openAssignment() {
            card.tap()
            app.swipeUp()
            let lab = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science lab'")).firstMatch
            XCTAssertTrue(lab.waitForExistence(timeout:4))
            lab.tap()
        }
        openAssignment()
        app.buttons["Change grade"].tap()
        let entry = app.textFields["Earned points"]
        entry.tap()
        entry.typeText("20")
        app.buttons["Save score"].tap()
        app.terminate()
        app.launch()
        XCTAssertTrue(card.waitForExistence(timeout:12))
        XCTAssertTrue(card.label.contains("92.5%"),card.label)
        XCTAssertTrue(card.label.contains("Adjusted"),card.label)
        openAssignment()
        app.buttons["Ignore for grading"].tap()
        app.terminate()
        app.launch()
        XCTAssertTrue(card.waitForExistence(timeout:12))
        XCTAssertTrue(card.label.contains("85%"),card.label)
        openAssignment()
        app.buttons["Include in grading"].tap()
        app.terminate()
        app.launch()
        XCTAssertTrue(card.waitForExistence(timeout:12))
        XCTAssertTrue(card.label.contains("42.5%"),card.label)
    }
}

extension DisclosureTests {
    func testAchievements() {
        let app = XCUIApplication()
        func open() {
            app.launch()
            let trophy = app.navigationBars.buttons["Achievements"]
            XCTAssertTrue(trophy.waitForExistence(timeout:12))
            XCTAssertFalse(app.collectionViews.buttons["Achievements"].exists)
            let gear = app.buttons["Settings"]
            XCTAssertTrue(gear.isHittable)
            XCTAssertGreaterThan(gear.frame.midX,app.frame.midX)
            XCTAssertGreaterThan(gear.frame.midY,app.frame.midY)
            trophy.tap()
            XCTAssertTrue(app.navigationBars["Achievements"].waitForExistence(timeout:6))
        }
        open()
        let control = app.steppers["Strong score target"]
        guard control.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        let before = control.label
        guard control.buttons.count == 2 else { XCTFail(control.debugDescription); return }
        let plus = control.buttons.element(boundBy:1)
        let minus = control.buttons.element(boundBy:0)
        plus.tap()
        let changed = control.label
        XCTAssertNotEqual(changed,before)
        app.terminate()
        open()
        XCTAssertTrue(control.waitForExistence(timeout:6))
        XCTAssertEqual(control.label,changed)
        minus.tap()
        XCTAssertEqual(control.label,before)
        if app.buttons["Set school year"].exists { app.buttons["Set school year"].tap() }
        else { app.buttons["Edit school year"].tap() }
        let save = app.buttons["Save"]
        guard save.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        save.tap()
        XCTAssertTrue(app.buttons["Edit school year"].waitForExistence(timeout:5))
        let history = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Badge history'")).firstMatch
        XCTAssertTrue(history.waitForExistence(timeout:5))
        app.swipeUp()
        XCTAssertTrue(app.staticTexts["Clear Slate"].waitForExistence(timeout:5))
        app.swipeDown()
        history.tap()
        XCTAssertTrue(app.navigationBars["Badge history"].waitForExistence(timeout:5))
    }
}

extension DisclosureTests {
    func testCalendarImport() {
        let app = XCUIApplication()
        app.launchArguments = ["testCalendarFile"]
        app.launch()
        let calendar = app.buttons["Assignment calendar"]
        XCTAssertTrue(calendar.waitForExistence(timeout:12))
        calendar.tap()
        app.swipeUp()
        let button = app.buttons["Import school calendar"]
        if button.exists { button.tap() } else { app.buttons["Replace imported calendar"].tap() }
        XCTAssertTrue(app.staticTexts["2027-03-15"].waitForExistence(timeout:6))
        XCTAssertEqual(app.staticTexts.matching(identifier:"Robotics club").count,3)
        app.buttons["Import all"].tap()
        let browse = app.buttons["Browse school dates"]
        guard browse.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        browse.tap()
        let result = app.buttons.matching(NSPredicate(format:"label CONTAINS '2027-03-15'")).firstMatch
        guard result.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        result.tap()
        XCTAssertTrue(app.staticTexts["Robotics club"].waitForExistence(timeout:6))
    }
}

extension DisclosureTests {
    func testLocalClasses() {
        let app = XCUIApplication()
        app.launch()
        let settings = app.buttons["Settings"]
        XCTAssertTrue(settings.waitForExistence(timeout:12))
        settings.tap()
        let local = app.buttons["Local classes"]
        if !local.isHittable { app.swipeUp() }
        guard local.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        local.tap()
        let field = app.textFields["Class name"]
        field.tap()
        let title = "Art " + String(UUID().uuidString.prefix(5))
        field.typeText(title)
        app.buttons["Create"].tap()
        XCTAssertTrue(app.staticTexts[title].waitForExistence(timeout:5))
        app.terminate()
        app.launch()
        let tile = app.buttons.matching(NSPredicate(format:"label BEGINSWITH %@",title)).firstMatch
        XCTAssertTrue(settings.waitForExistence(timeout:12))
        if !tile.isHittable { app.swipeUp() }
        guard tile.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        tile.tap()
        XCTAssertTrue(app.buttons["Add local assignment"].waitForExistence(timeout:5))
        XCTAssertFalse(app.buttons["Class modules"].exists)
    }
}

extension DisclosureTests {
    func testSparkHistory() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.buttons["Spark"].waitForExistence(timeout:12))
        app.terminate()
        app.launchArguments = ["testSparkHistory"]
        app.launch()
        let spark = app.buttons["Spark"]
        XCTAssertTrue(spark.waitForExistence(timeout:12))
        spark.tap()
        app.buttons["Saved answers"].tap()
        let match = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Plan my week'")).firstMatch
        guard match.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        match.tap()
        XCTAssertTrue(app.staticTexts["Finish your lab first."].waitForExistence(timeout:5))
        app.buttons["Reuse Question"].tap()
        XCTAssertTrue(app.buttons["Saved answers"].waitForExistence(timeout:5))
        app.buttons["Saved answers"].tap()
        app.buttons["Clear All"].tap()
        app.buttons.matching(identifier:"Clear All").allElementsBoundByIndex.last?.tap()
        XCTAssertTrue(app.staticTexts["No saved questions"].waitForExistence(timeout:6))
    }
}

extension DisclosureTests {
    func testPrivateBackups() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let settings = app.buttons["Settings"]
        XCTAssertTrue(settings.waitForExistence(timeout:12))
        settings.tap()
        let link = app.buttons["Private iCloud backups"]
        if !link.isHittable { app.swipeUp() }
        XCTAssertTrue(link.wait(for:\.isHittable, toEqual:true, timeout:6))
        link.tap()
        let toggle = app.switches["Automatic backups"].firstMatch
        XCTAssertTrue(toggle.waitForExistence(timeout:6))
        XCTAssertEqual(toggle.value as? String, "0")
        toggle.coordinate(withNormalizedOffset:CGVector(dx:0.94,dy:0.5)).tap()
        let now = app.buttons["Back up now"]
        XCTAssertTrue(now.waitForExistence(timeout:6))
        now.tap()
        toggle.coordinate(withNormalizedOffset:CGVector(dx:0.94,dy:0.5)).tap()
        XCTAssertTrue(now.waitForNonExistence(timeout:5))
        app.buttons["Load backup history"].tap()
        let versions = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Restore…'"))
        XCTAssertEqual(versions.count, 2)
        versions.firstMatch.tap()
        app.alerts.buttons["Cancel"].tap()
        versions.firstMatch.tap()
        app.alerts.buttons["Restore backup"].tap()
        XCTAssertTrue(app.staticTexts["Restored. Your previous work is in Recovery points."].waitForExistence(timeout:6))
    }

    func testRecovery() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let settings = app.buttons["Settings"]
        XCTAssertTrue(settings.waitForExistence(timeout:12))
        settings.tap()
        let points = app.buttons["Recovery points"]
        if !points.isHittable { app.swipeUp() }
        points.tap()
        let create = app.buttons["Create Recovery Point"]
        XCTAssertTrue(create.waitForExistence(timeout:5))
        XCTAssertTrue(create.wait(for:\.isHittable,toEqual:true,timeout:5))
        create.tap()
        let restore = app.buttons.matching(identifier:"Restore…").firstMatch
        guard restore.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        restore.tap()
        app.alerts.buttons["Cancel"].tap()
        restore.tap()
        app.alerts.buttons["Restore"].tap()
        XCTAssertTrue(app.alerts["Local data restored"].waitForExistence(timeout:6))
        app.alerts.buttons["OK"].tap()
        app.buttons.matching(identifier:"Delete…").firstMatch.tap()
        app.alerts.buttons["Delete"].tap()
        XCTAssertTrue(restore.waitForNonExistence(timeout:4))
    }
}

extension DisclosureTests {
    func testDailyBrief() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let menu = app.buttons["Jump to section"]
        XCTAssertTrue(menu.waitForExistence(timeout:12))
        menu.tap()
        app.buttons["Daily summary"].tap()
        let lab = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Science lab'")).firstMatch
        guard lab.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        lab.tap()
        XCTAssertTrue(app.navigationBars["Assignment"].waitForExistence(timeout:4))
        goBack(app)
        app.buttons["Reminder"].tap()
        let toggle = app.switches["Daily reminder"]
        XCTAssertTrue(toggle.waitForExistence(timeout:5))
        toggle.coordinate(withNormalizedOffset:CGVector(dx:0.94,dy:0.5)).tap()
        if !app.staticTexts["Local time"].waitForExistence(timeout:4) { XCTFail(app.debugDescription) }
        app.terminate()
        app.launchArguments = ["syntheticDaily"]
        app.launch()
        XCTAssertTrue(lab.waitForExistence(timeout:10))
        XCTAssertTrue(app.buttons["Reminder"].exists)
    }
}

extension DisclosureTests {
    func testThread() {
        let app = XCUIApplication()
        app.launchArguments = ["fixtureThread"]
        app.launch()
        XCTAssertTrue(app.buttons["Spark"].waitForExistence(timeout:12))
        app.buttons["Spark"].tap()
        let ask = app.buttons["Ask Spark"]
        XCTAssertTrue(ask.waitForExistence(timeout:6))
        ask.tap()
        XCTAssertTrue(app.staticTexts["Start with the lab."].waitForExistence(timeout:5))
        let field = app.textFields.firstMatch
        if !field.isHittable { app.swipeUp() }
        field.tap()
        field.typeText("What next?")
        if !ask.isHittable { app.swipeUp() }
        ask.tap()
        guard app.staticTexts["Next, check the essay."].waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        let reset = app.buttons["New conversation"]
        if !reset.isHittable { app.swipeUp() }
        reset.tap()
        XCTAssertFalse(app.staticTexts["Start with the lab."].exists)
    }

    func testTransfer() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launchArguments = ["fixtureBackup"]
        app.launch()
        XCTAssertTrue(app.buttons["Settings"].waitForExistence(timeout:12))
        app.buttons["Settings"].tap()
        let points = app.buttons["Recovery points"]
        if !points.isHittable { app.swipeUp() }
        points.tap()
        let transfer = app.buttons["Portable backup"]
        guard transfer.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        transfer.tap()
        app.buttons["Prepare encrypted backup"].tap()
        XCTAssertTrue(app.buttons["Copy recovery key"].waitForExistence(timeout:4))
        let choose = app.buttons["Choose backup file"]
        if !choose.isHittable { app.swipeUp() }
        choose.tap()
        app.swipeUp()
        app.buttons["Preview backup"].tap()
        app.swipeUp()
        app.buttons["Restore backup…"].tap()
        app.alerts.buttons["Restore"].tap()
        XCTAssertTrue(app.alerts.staticTexts["Backup restored. A recovery point was saved."].waitForExistence(timeout:5))
    }
}

extension DisclosureTests {
    func testSubscribe() {
        let app = XCUIApplication()
        app.launch()
        let calendar = app.buttons["Assignment calendar"]
        XCTAssertTrue(calendar.waitForExistence(timeout:12))
        calendar.tap()
        app.swipeUp()
        app.buttons["Subscribe to calendar"].tap()
        let field = app.alerts.secureTextFields.firstMatch
        field.tap()
        field.typeText("https://example.invalid/school.ics")
        app.alerts.buttons["Preview"].tap()
        XCTAssertTrue(app.staticTexts["Assembly"].waitForExistence(timeout:6))
        app.buttons["Import all"].tap()
        XCTAssertTrue(app.buttons["Unsubscribe and remove dates"].waitForExistence(timeout:5))
    }
}

extension DisclosureTests {
    func testAttachment() {
        let app = XCUIApplication()
        app.launch()
        let science = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(science.waitForExistence(timeout:12))
        science.tap()
        app.buttons["Class modules"].tap()
        let file = app.buttons["Lab notes"]
        XCTAssertTrue(file.waitForExistence(timeout:6))
        file.tap()
        guard app.staticTexts["Lab handout."].waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
    }
}

extension DisclosureTests {
    func testGradeBadges() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launchArguments = ["gradeBadges","fixtureCategories"]
        app.launch()
        let science = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(science.waitForExistence(timeout:12))
        science.tap()
        app.buttons["Grade weights"].tap()
        app.navigationBars.buttons["Save"].tap()
        app.buttons["Categorize class with Spark"].tap()
        app.buttons["Fill unassigned"].tap()
        XCTAssertTrue(app.staticTexts["Categorized 2 of 2."].waitForExistence(timeout:5))
        app.swipeUp()
        let lab = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Lab report'")).firstMatch
        guard lab.waitForExistence(timeout:4) else { XCTFail(app.debugDescription); return }
        XCTAssertTrue(lab.label.contains("Tests, weight 60%"),lab.label)
        XCTAssertTrue(lab.label.contains("100% · A+"),lab.label)
        goBack(app)
        app.buttons["Jump to section"].tap()
        app.buttons["Recent grades"].tap()
        app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Recent grades'")).firstMatch.tap()
        let perfect = app.buttons.matching(NSPredicate(format:"label CONTAINS '100% · A+'")).firstMatch
        XCTAssertTrue(perfect.waitForExistence(timeout:4))
        XCTAssertTrue(app.buttons.matching(NSPredicate(format:"label CONTAINS '80% · B-'")).firstMatch.exists)
        XCTAssertEqual(app.buttons.matching(NSPredicate(format:"label CONTAINS 'Tests, weight 60%'")).count,2)
        perfect.tap()
        XCTAssertTrue(app.navigationBars["Assignment"].waitForExistence(timeout:4))
        goBack(app)
        let image = XCTAttachment(screenshot:app.screenshot())
        image.name = "Grade history"
        image.lifetime = .keepAlways
        add(image)
    }

    func testSparkCategories() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launchArguments = ["fixtureCategories"]
        app.launch()
        let science = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(science.waitForExistence(timeout:12))
        science.tap()
        app.buttons["Grade weights"].tap()
        app.navigationBars.buttons["Save"].tap()
        let bulk = app.buttons["Categorize class with Spark"]
        XCTAssertTrue(bulk.waitForExistence(timeout:5))
        let lab = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Science lab'")).firstMatch
        if !lab.isHittable { app.swipeUp() }
        lab.tap()
        let picker = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Grade category'")).firstMatch
        XCTAssertTrue(app.navigationBars["Assignment"].waitForExistence(timeout:4))
        app.swipeUp()
        picker.tap()
        app.buttons["Homework"].tap()
        if !app.buttons["Grade category, Homework"].exists { app.swipeUp() }
        guard app.buttons["Grade category, Homework"].waitForExistence(timeout:3) else { XCTFail(app.debugDescription); return }
        goBack(app)
        for _ in 0..<3 where !bulk.exists || !bulk.isHittable { app.swipeDown() }
        bulk.tap()
        app.buttons["Fill unassigned"].tap()
        XCTAssertTrue(app.staticTexts["Categorized 2 of 2."].waitForExistence(timeout:5))
        if !lab.isHittable { app.swipeUp() }
        lab.tap()
        XCTAssertTrue(app.navigationBars["Assignment"].waitForExistence(timeout:4))
        app.swipeUp()
        guard app.buttons["Grade category, Homework"].waitForExistence(timeout:3) else { XCTFail(app.debugDescription); return }
        app.buttons["Categorize with Spark"].tap()
        XCTAssertTrue(app.buttons["Grade category, Tests"].waitForExistence(timeout:3))
    }

    func testGradeActivityUndo() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launchArguments = ["lockedGrade"]
        app.launch()
        let science = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(science.waitForExistence(timeout:12))
        science.tap()
        app.buttons["Class modules"].tap()
        let lab = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Science lab'")).firstMatch
        XCTAssertTrue(lab.waitForExistence(timeout:6))
        lab.tap()
        XCTAssertTrue(app.staticTexts["Locked in Canvas"].waitForExistence(timeout:4))
        XCTAssertTrue(app.staticTexts["17 / 20"].exists)
        app.buttons["Change grade"].tap()
        let total = app.textFields["Points possible"]
        total.tap()
        total.typeText("25")
        app.buttons["Save score"].tap()
        XCTAssertTrue(app.staticTexts["17 / 25"].waitForExistence(timeout:4))
        let history = app.buttons["Grade history"]
        if !history.isHittable { app.swipeUp() }
        XCTAssertTrue(history.waitForExistence(timeout:5))
        history.tap()
        let undo = app.buttons["Undo grade change"]
        XCTAssertTrue(undo.waitForExistence(timeout:5))
        if !undo.isHittable { app.swipeUp() }
        undo.tap()
        app.buttons["Undo change"].tap()
        XCTAssertTrue(undo.waitForNonExistence(timeout:5))
        goBack(app)
        XCTAssertTrue(app.staticTexts["17 / 20"].waitForExistence(timeout:4))
    }

    func testLockedAssignmentGrade() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launchArguments = ["lockedGrade"]
        app.launch()
        let science = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(science.waitForExistence(timeout:12))
        science.tap()
        app.buttons["Class modules"].tap()
        let lab = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Science lab'")).firstMatch
        XCTAssertTrue(lab.waitForExistence(timeout:6))
        lab.tap()
        XCTAssertTrue(app.staticTexts["Locked in Canvas"].waitForExistence(timeout:4))
        XCTAssertTrue(app.staticTexts["17 / 20"].exists)
        app.buttons["Change grade"].tap()
        let field = app.textFields["Earned points"]
        field.tap()
        field.typeText("19")
        let total = app.textFields["Points possible"]
        total.tap()
        total.typeText("25")
        app.buttons["Save score"].tap()
        XCTAssertTrue(app.staticTexts["19 / 25"].waitForExistence(timeout:4))
        app.buttons["Restore Canvas grade"].tap()
        XCTAssertTrue(app.staticTexts["17 / 20"].waitForExistence(timeout:4))
        app.buttons["Ignore for grading"].tap()
        app.buttons["Include in grading"].tap()
        XCTAssertTrue(app.staticTexts["17 / 20"].waitForExistence(timeout:4))
        app.swipeUp()
        XCTAssertTrue(app.staticTexts["Bring a notebook"].waitForExistence(timeout:4))
    }

    func testNewestAssignments() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let science = app.buttons.matching(NSPredicate(format:"label BEGINSWITH 'Science,'")).firstMatch
        XCTAssertTrue(science.waitForExistence(timeout:12))
        science.tap()
        app.swipeUp()
        func row(_ name: String) -> XCUIElement {
            app.buttons.matching(NSPredicate(format:"label CONTAINS %@", name)).firstMatch
        }
        let quiz = row("Locked quiz"), lab = row("Science lab"), notes = row("Field notes")
        guard [quiz,lab,notes].allSatisfy({ $0.waitForExistence(timeout:3) && $0.isHittable }) else {
            XCTFail(app.debugDescription)
            return
        }
        XCTAssertLessThan(quiz.frame.minY, lab.frame.minY)
        XCTAssertLessThan(lab.frame.minY, notes.frame.minY)
        quiz.tap()
        XCTAssertTrue(app.staticTexts["Locked in Canvas"].waitForExistence(timeout:4))
        app.swipeUp()
        XCTAssertTrue(app.staticTexts["Quiz instructions"].waitForExistence(timeout:4))
        XCTAssertFalse(app.buttons["Change grade"].exists)
    }
}

extension DisclosureTests {
    func testSparkSources() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        XCTAssertTrue(app.buttons["Spark"].waitForExistence(timeout:15))
        app.buttons["Spark"].tap()
        let sources = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Search Spark sources'")).firstMatch
        guard sources.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        sources.tap()
        let filter = app.textFields["Class, assignment or feedback"]
        guard filter.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        filter.tap()
        filter.typeText("Field notes")
        XCTAssertTrue(app.staticTexts["Field notes"].waitForExistence(timeout:4))
    }

    func testSparkLesson() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        XCTAssertTrue(app.buttons["Spark"].waitForExistence(timeout:15))
        app.buttons["Spark"].tap()
        let add = app.buttons["Add a Canvas lesson"]
        guard add.waitForExistence(timeout:4) else { XCTFail(app.debugDescription); return }
        add.tap()
        app.buttons["Science"].tap()
        let page = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Lab instructions'")).firstMatch
        guard page.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        XCTAssertFalse(app.staticTexts["Next unit"].exists)
        page.tap()
        XCTAssertTrue(app.buttons["Remove Lab instructions"].waitForExistence(timeout:6))
    }
}

extension DisclosureTests {
    func testStudyTools() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        XCTAssertTrue(app.buttons["Spark"].waitForExistence(timeout:15))
        app.buttons["Spark"].tap()
        let tools = app.buttons["Study tools"]
        if !tools.waitForExistence(timeout:4) || !tools.isHittable { app.swipeUp() }
        guard tools.isHittable else { XCTFail(app.debugDescription); return }
        tools.tap()
        let practice = app.buttons["Practice · Science"]
        guard practice.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        practice.tap()
        app.buttons["Reveal answer"].tap()
        XCTAssertTrue(app.staticTexts["temperature"].waitForExistence(timeout:4))
        app.buttons["Got it"].tap()
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format:"label BEGINSWITH 'Practice complete'")).firstMatch.waitForExistence(timeout:4))
    }
}

extension DisclosureTests {
    func testSparkEvidence() {
        let app = XCUIApplication()
        app.launchArguments = ["fixtureThread"]
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        XCTAssertTrue(app.buttons["Spark"].waitForExistence(timeout:15))
        app.buttons["Spark"].tap()
        let ask = app.buttons["Ask Spark"]
        XCTAssertTrue(ask.waitForExistence(timeout:6))
        if !ask.isHittable { app.swipeUp() }
        ask.tap()
        let sources = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Sources used'")).firstMatch
        guard sources.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        sources.tap()
        let lab = app.buttons.matching(NSPredicate(format:"label CONTAINS 'Science lab'")).firstMatch
        guard lab.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
        lab.tap()
        guard app.staticTexts.matching(NSPredicate(format:"label CONTAINS 'Bring a notebook'")).firstMatch.waitForExistence(timeout:5) else { XCTFail(app.debugDescription); return }
    }
}

extension DisclosureTests {
    func testWeeklyReport() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        XCTAssertTrue(app.buttons["Jump to section"].waitForExistence(timeout:15))
        app.buttons["Jump to section"].tap()
        app.buttons["Weekly report"].tap()
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format:"label CONTAINS 'Science lab'")).firstMatch.waitForExistence(timeout:5))
        app.buttons["Reminder"].tap()
        let toggle = app.switches["Weekly reminder"]
        XCTAssertTrue(toggle.waitForExistence(timeout:5))
        toggle.coordinate(withNormalizedOffset:CGVector(dx:0.94,dy:0.5)).tap()
        XCTAssertTrue(app.staticTexts["Local time"].waitForExistence(timeout:5))
        XCTAssertTrue(app.buttons.matching(NSPredicate(format:"label CONTAINS 'Weekday'")).firstMatch.exists)
    }
}

extension DisclosureTests {
    func testAutomaticRecovery() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launch()
        let settings = app.buttons["Settings"]
        XCTAssertTrue(settings.waitForExistence(timeout:12))
        settings.tap()
        let points = app.buttons["Recovery points"]
        if !points.isHittable { app.swipeUp() }
        points.tap()
        let toggle = app.switches["Automatic recovery"]
        XCTAssertTrue(toggle.waitForExistence(timeout:6))
        let control = toggle.coordinate(withNormalizedOffset:CGVector(dx:0.94,dy:0.5))
        control.tap()
        XCTAssertTrue(app.buttons["Restore…"].waitForExistence(timeout:5))
        control.tap()
        XCTAssertTrue(app.staticTexts["Automatic · paused"].waitForExistence(timeout:5))
        XCTAssertTrue(app.buttons["Restore…"].exists)
    }
}

extension DisclosureTests {
    func testSparkGradeBatch() {
        let app = XCUIApplication()
        app.launchEnvironment["FIXTURE_SLOT"] = UUID().uuidString
        app.launchArguments = ["gradeBadges"]
        app.launch()
        XCTAssertTrue(app.buttons["Spark"].waitForExistence(timeout:12))
        app.buttons["Spark"].tap()
        app.buttons["Bulk grade editor"].firstMatch.tap()
        let input = app.textViews["Grade instructions"]
        guard input.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        input.tap()
        input.typeText("Science | Lab report | ignore\nScience | Reading notes | 18/20")
        app.buttons["Review changes"].tap()
        XCTAssertTrue(app.staticTexts["8/10 → 18/20 (adjusted)"].waitForExistence(timeout:6))
        let apply = app.buttons["Apply 2 changes"]
        if !apply.isHittable { app.swipeUp() }
        XCTAssertTrue(apply.waitForExistence(timeout:6))
        XCTAssertTrue(app.staticTexts["93.33% → 90%"].exists)
        apply.tap()
        app.buttons["Apply selected changes"].tap()
        let undo = app.buttons["Undo batch (2)"]
        guard undo.waitForExistence(timeout:6) else { XCTFail(app.debugDescription); return }
        undo.tap()
        app.buttons["Undo entire batch"].tap()
        XCTAssertTrue(undo.waitForNonExistence(timeout:5))
        app.buttons["batchActivity"].tap()
        XCTAssertTrue(app.staticTexts["18/20 (adjusted) → 8/10"].waitForExistence(timeout:5))
    }
}
