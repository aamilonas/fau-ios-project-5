//
//  ResultView.swift
//  TriviaG
//
//  Created by Angelo Milonas on 11/9/25.
//

import SwiftUI

struct ResultView: View {
    
    @EnvironmentObject var quizVM: QuizViewModel
    @Environment(\.dismiss) var dismiss
    
    let score: Int
    let total: Int
    
    var body: some View {
        VStack(spacing: 30) {
            
            Text("Quiz Completed!")
                .font(.largeTitle)
                .bold()
            
            Text("Your Score")
                .font(.title2)
            
            Text("\(score) / \(total)")
                .font(.system(size: 50, weight: .bold))
                .foregroundColor(scoreColor)
            
            // Restart Button
            Button(action: {
                quizVM.resetQuiz()
                dismiss()
            }) {
                Text("Play Again")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            
            // Go Home
            Button(action: {
                quizVM.resetQuiz()
                dismiss()
            }) {
                Text("Back to Home")
                    .frame(maxWidth: .infinity)
                    .padding()
            }
        }
        .padding()
    }
    
    // Score color based on performance
    private var scoreColor: Color {
        if total == 0 { return .primary }
        let percent = Double(score) / Double(total)
        switch percent {
        case 0.8...1: return .green
        case 0.5..<0.8: return .yellow
        default: return .red
        }
    }
}

#Preview {
    ResultView(score: 3, total: 5)
        .environmentObject(QuizViewModel())
}
