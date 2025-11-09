//
//  QuizView.swift
//  TriviaG
//
//  Created by Angelo Milonas on 11/9/25.
//

import SwiftUI

struct QuizView: View {
    
    @EnvironmentObject var quizVM: QuizViewModel
    @Environment(\.dismiss) var dismiss
    
    let selectedOptions: SelectedOptions
    
    var body: some View {
        VStack {
            if quizVM.isLoadingQuestions {
                ProgressView("Loading Questions…")
                    .font(.title2)
            } else if let error = quizVM.errorMessage {
                Text(error).foregroundStyle(.red).padding()
            } else if quizVM.questions.isEmpty {
                Text("No questions available.").padding()
            } else {
                // Header: full-quiz timer + question progress
                VStack(alignment: .leading, spacing: 12) {
                    Text("Time Left: \(formattedTime(quizVM.timeRemaining))")
                        .font(.headline)
                        .foregroundColor(quizVM.timeRemaining <= 10 ? .red : .primary)
                    
                    Text("Question \(quizVM.currentIndex + 1) / \(quizVM.questions.count)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .padding(.top, 8)
                
                // Question text
                Text(quizVM.questions[quizVM.currentIndex].question)
                    .font(.title3.bold())
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.top, 4)
                
                // Answers list
                List(quizVM.questions[quizVM.currentIndex].allAnswers) { answer in
                    HStack {
                        Text(answer.text)
                        Spacer()
                        if quizVM.selectedAnswer?.id == answer.id {
                            Image(systemName: "checkmark.circle.fill")
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture { quizVM.selectedAnswer = answer }
                }
                .listStyle(.insetGrouped)
                
                // Submit button
                Button {
                    quizVM.submitAnswer()
                } label: {
                    Text("Submit")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(quizVM.selectedAnswer == nil ? Color.gray : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
                .disabled(quizVM.selectedAnswer == nil)
                .padding(.bottom, 8)
            }
        }
        .onAppear {
            // If user navigates here directly, ensure quiz has started with given options
            if quizVM.questions.isEmpty {
                quizVM.startQuiz(with: selectedOptions)
            }
        }
        .sheet(isPresented: $quizVM.isQuizCompleted) {
            ResultView(score: quizVM.score, total: quizVM.questions.count)
                .environmentObject(quizVM)
        }
        .navigationTitle("Trivia")
        .navigationBarTitleDisplayMode(.inline)
        .background(
            LinearGradient(colors: [.white, Color(.systemGroupedBackground)],
                           startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
        )
    }
    
    private func formattedTime(_ seconds: Int) -> String {
        let m = seconds / 60
        let s = seconds % 60
        if m > 0 {
            return "\(m)m \(s)s"
        } else {
            return "\(s)s"
        }
    }
}

#Preview {
    QuizView(selectedOptions: SelectedOptions())
        .environmentObject(QuizViewModel())
}
