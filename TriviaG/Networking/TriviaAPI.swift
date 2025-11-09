//
//  TriviaAPI.swift
//  TriviaG
//
//  Created by Angelo Milonas on 11/9/25.
//

import Foundation
import UIKit

class TriviaAPI {
    
    // Fetch available categories from Open Trivia DB
    func fetchCategories() async throws -> [TriviaCategory] {
        let url = URL(string: "https://opentdb.com/api_category.php")!
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let categoryResponse = try JSONDecoder().decode(CategoryResponse.self, from: data)
        return categoryResponse.triviaCategories
    }
    
    // Fetch questions based on user-selected options
    func fetchQuestions(amount: Int, category: Int?, difficulty: String?, type: String?) async throws -> [TriviaQuestion] {
        var urlString = "https://opentdb.com/api.php?amount=\(amount)"
        
        if let category = category {
            urlString += "&category=\(category)"
        }
        if let difficulty = difficulty {
            urlString += "&difficulty=\(difficulty)"
        }
        if let type = type {
            urlString += "&type=\(type)"
        }
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(TriviaResponse.self, from: data)
        
        return response.results.map { rawQuestion in
            TriviaQuestion(
                question: rawQuestion.question.htmlDecoded,
                correctAnswer: rawQuestion.correct_answer.htmlDecoded,
                incorrectAnswers: rawQuestion.incorrect_answers.map { $0.htmlDecoded }
            )
        }
    }
}

// MARK: - Response Models

struct CategoryResponse: Codable {
    let triviaCategories: [TriviaCategory]
    
    enum CodingKeys: String, CodingKey {
        case triviaCategories = "trivia_categories"
    }
}

// NOTE: Hashable added for Picker selection support
struct TriviaCategory: Identifiable, Codable, Hashable {
    let id: Int
    let name: String
}

struct TriviaResponse: Codable {
    let results: [RawTriviaQuestion]
}

struct RawTriviaQuestion: Codable {
    let question: String
    let correct_answer: String
    let incorrect_answers: [String]
}

// MARK: - HTML Decode Helper

extension String {
    var htmlDecoded: String {
        guard let data = self.data(using: .utf8) else { return self }
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]
        if let decoded = try? NSAttributedString(data: data, options: options, documentAttributes: nil) {
            return decoded.string
        }
        return self
    }
}
