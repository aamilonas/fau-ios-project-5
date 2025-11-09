//
//  QuizViewModel.swift
//  TriviaG
//
//  Created by Angelo Milonas on 11/9/25.
//

import Foundation
import Combine

class QuizViewModel: ObservableObject {
    
    @Published var questions: [TriviaQuestion] = []
    @Published var currentIndex: Int = 0
    @Published var selectedAnswer: AnswerChoice? = nil
    @Published var score: Int = 0
    @Published var isQuizCompleted: Bool = false
    
    // Full-quiz timer (no per-question timer)
    @Published var timeRemaining: Int = 60
    @Published var isLoadingQuestions: Bool = false
    @Published var errorMessage: String? = nil
    
    private var timer: Timer?
    private let api = TriviaAPI()
    
    // MARK: - Lifecycle
    
    func startQuiz(with options: SelectedOptions) {
        resetQuiz()
        timeRemaining = max(10, options.quizDurationSeconds) // safety minimum
        Task { await loadQuestions(options: options) }
    }
    
    @MainActor
    private func loadQuestions(options: SelectedOptions) async {
        isLoadingQuestions = true
        errorMessage = nil
        do {
            let fetched = try await api.fetchQuestions(
                amount: options.amount,
                category: options.category?.id,
                difficulty: options.difficulty,
                type: options.type
            )
            questions = fetched
            startTimer() // start total quiz timer once questions arrive
        } catch {
            errorMessage = "Unable to load questions. Try again."
        }
        isLoadingQuestions = false
    }
    
    // MARK: - Quiz Logic
    
    func submitAnswer() {
        guard currentIndex < questions.count else { return }
        if let selected = selectedAnswer, selected.isCorrect { score += 1 }
        goToNextQuestion()
    }
    
    private func goToNextQuestion() {
        selectedAnswer = nil
        if currentIndex + 1 < questions.count {
            currentIndex += 1
        } else {
            finishQuiz()
        }
    }
    
    func resetQuiz() {
        timer?.invalidate()
        questions = []
        currentIndex = 0
        selectedAnswer = nil
        score = 0
        isQuizCompleted = false
        timeRemaining = 60
        errorMessage = nil
        isLoadingQuestions = false
    }
    
    private func finishQuiz() {
        timer?.invalidate()
        isQuizCompleted = true
    }
    
    // MARK: - Timer (full-quiz)
    
    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
            } else {
                self.finishQuiz() // time's up → show results
            }
        }
    }
}
