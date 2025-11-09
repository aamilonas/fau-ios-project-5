//
//  TriviaQuestion.swift
//  TriviaG
//
//  Created by Angelo Milonas on 11/9/25.
//

import Foundation

struct TriviaQuestion: Identifiable {
    let id = UUID()
    let question: String
    let correctAnswer: String
    let incorrectAnswers: [String]
    let allAnswers: [AnswerChoice]   // stored, not computed
    
    init(question: String, correctAnswer: String, incorrectAnswers: [String]) {
        self.question = question
        self.correctAnswer = correctAnswer
        self.incorrectAnswers = incorrectAnswers
        
        let correct = AnswerChoice(text: correctAnswer, isCorrect: true)
        let incorrect = incorrectAnswers.map { AnswerChoice(text: $0, isCorrect: false) }
        self.allAnswers = (incorrect + [correct]).shuffled()   // shuffle once
    }
}

struct AnswerChoice: Identifiable {
    let id = UUID()
    let text: String
    let isCorrect: Bool
}
