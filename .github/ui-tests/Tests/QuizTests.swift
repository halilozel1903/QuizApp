import XCTest

final class QuizTests: AppTestCase {
    func testAnswersEveryQuestionAndRestarts() throws {
        waitFor(app.staticTexts["1/13"])
        try screenshot("question")

        // The first answer is right, so the score goes up.
        app.buttons["True"].tap()
        waitFor(app.staticTexts["Score: 1"])
        try screenshot("correct")

        for _ in 2...13 { app.buttons["True"].tap() }

        // Nine of the thirteen statements are true.
        let alert = app.alerts["Finished"]
        waitFor(alert)
        XCTAssertTrue(alert.staticTexts["You got 9 of 13 right. Do you want to start over?"].exists)
        sleep(2)
        try screenshot("result")

        alert.buttons["Restart"].tap()
        waitFor(app.staticTexts["1/13"])
        waitFor(app.staticTexts["Score: 0"])
    }
}
