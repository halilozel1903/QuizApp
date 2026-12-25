import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var progressBar: UIView!
    @IBOutlet weak var progressLabel: UILabel!

    private var quiz = Quiz(questions: QuestionBank.questions)
    private let feedbackLabel = UILabel()

    /// The width that the storyboard gives the progress bar.
    private var progressWidth: NSLayoutConstraint? {
        progressBar.constraints.first { $0.firstAttribute == .width }
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpFeedbackLabel()
        updateUI()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updateProgressBar()
    }

    /// The True button has tag 1 and the False button has tag 2.
    @IBAction func answerPressed(_ sender: UIButton) {
        let isCorrect = quiz.answer(sender.tag == 1)
        showFeedback(isCorrect: isCorrect)
        updateUI()
        if quiz.current == nil { showResult() }
    }

    private func updateUI() {
        scoreLabel.text = "Score: \(quiz.score)"
        guard let question = quiz.current else { return }
        questionLabel.text = question.text
        progressLabel.text = "\(quiz.index + 1)/\(quiz.questions.count)"
        updateProgressBar()
    }

    private func updateProgressBar() {
        let step = min(quiz.index + 1, quiz.questions.count)
        progressWidth?.constant = view.bounds.width * CGFloat(step) / CGFloat(quiz.questions.count)
    }

    private func showResult() {
        let alert = UIAlertController(
            title: "Finished",
            message: "You got \(quiz.score) of \(quiz.questions.count) right. Do you want to start over?",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Restart", style: .default) { [weak self] _ in
            self?.quiz.restart()
            self?.updateUI()
        })
        present(alert, animated: true)
    }

    // MARK: - Feedback

    private func setUpFeedbackLabel() {
        feedbackLabel.font = .preferredFont(forTextStyle: .headline)
        feedbackLabel.textColor = .white
        feedbackLabel.textAlignment = .center
        feedbackLabel.layer.cornerRadius = 22
        feedbackLabel.layer.masksToBounds = true
        feedbackLabel.alpha = 0
        feedbackLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(feedbackLabel)
        NSLayoutConstraint.activate([
            feedbackLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            feedbackLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            feedbackLabel.widthAnchor.constraint(equalToConstant: 140),
            feedbackLabel.heightAnchor.constraint(equalToConstant: 44),
        ])
    }

    /// Shows a short message that does not block the next answer.
    private func showFeedback(isCorrect: Bool) {
        feedbackLabel.text = isCorrect ? "Correct!" : "Wrong!"
        feedbackLabel.backgroundColor = isCorrect ? .systemGreen : .systemRed
        feedbackLabel.layer.removeAllAnimations()
        feedbackLabel.alpha = 1
        UIView.animate(withDuration: 0.3, delay: 1, options: .allowUserInteraction) {
            self.feedbackLabel.alpha = 0
        }
        UIAccessibility.post(notification: .announcement, argument: feedbackLabel.text)
    }
}
