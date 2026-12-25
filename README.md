# Quizzler

[![CI](https://github.com/halilozel1903/QuizApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/QuizApp/actions/workflows/ci.yml)

A true or false quiz for iPhone and iPad, written in Swift with UIKit. Thirteen statements, a score, a progress bar and a result at the end.

| A question | After a right answer | Result |
| :---: | :---: | :---: |
| <img src="docs/screenshots/question.png" width="220" alt="A question"> | <img src="docs/screenshots/correct.png" width="220" alt="After a right answer"> | <img src="docs/screenshots/result.png" width="220" alt="Result"> |

## How it works

- [`Question.swift`](Quizzler/Question.swift) holds the rules of the quiz: the current question, the score and restarting. It knows nothing about the user interface.
- [`QuestionBank.swift`](Quizzler/QuestionBank.swift) lists the statements and their answers. Add your own there, and the progress bar and the result follow.
- [`ViewController.swift`](Quizzler/ViewController.swift) shows the question and says whether the answer was right, without blocking the next one.

## Build

Open `Quizzler.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.

CI builds the app and answers the whole quiz on a simulator.
