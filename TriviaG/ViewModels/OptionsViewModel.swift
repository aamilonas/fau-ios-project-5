//
//  OptionsViewModel.swift
//  TriviaG
//
//  Created by Angelo Milonas on 11/9/25.
//

import Foundation
import Combine

class OptionsViewModel: ObservableObject {
    
    @Published var categories: [TriviaCategory] = []
    @Published var selectedOptions = SelectedOptions()
    @Published var isLoadingCategories: Bool = false
    @Published var errorMessage: String? = nil
    
    private let api = TriviaAPI()
    
    init() {
        Task { await loadCategories() }
    }
    
    @MainActor
    func loadCategories() async {
        isLoadingCategories = true
        errorMessage = nil
        do {
            categories = try await api.fetchCategories()
        } catch {
            errorMessage = "Failed to load categories. Please check your internet connection."
        }
        isLoadingCategories = false
    }
    
    func canStartQuiz() -> Bool {
        selectedOptions.amount > 0
    }
}

// MARK: - Selected Options Model (merged to reduce file count)

/// Holds all quiz configuration selected on the options screen.
struct SelectedOptions {
    var amount: Int = 5                       // number of questions
    var category: TriviaCategory? = nil       // optional category
    var difficulty: String? = nil             // "easy" | "medium" | "hard" | nil
    var type: String? = nil                   // "multiple" | "boolean" | nil
    var quizDurationSeconds: Int = 60         // full-quiz timer (default 1 minute)
}
