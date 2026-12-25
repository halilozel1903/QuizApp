struct Question {
    let text: String
    let answer: Bool
}

/// The rules of the quiz, without any user interface.
struct Quiz {
    let questions: [Question]
    private(set) var index = 0
    private(set) var score = 0

    /// Nil after the last question.
    var current: Question? {
        index < questions.count ? questions[index] : nil
    }

    /// Counts the answer, moves on to the next question and returns whether the answer was right.
    mutating func answer(_ answer: Bool) -> Bool {
        guard let question = current else { return false }
        let isCorrect = question.answer == answer
        if isCorrect { score += 1 }
        index += 1
        return isCorrect
    }

    mutating func restart() {
        index = 0
        score = 0
    }
}
