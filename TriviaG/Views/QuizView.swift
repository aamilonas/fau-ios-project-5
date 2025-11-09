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
        ZStack {
            // BG3 minimal with faint peach overlay
            LinearGradient(
                colors: [Color.white, Color(.systemBackground)],
                startPoint: .top, endPoint: .bottom
            )
            .overlay(
                LinearGradient(
                    colors: [Color(.systemPink).opacity(0.05), .clear],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                )
            )
            .ignoresSafeArea()
            
            VStack(spacing: 12) {
                // Header: Time + Progress inside glass card
                GlassCard {
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Time Left")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(formattedTime(quizVM.timeRemaining))
                                .font(.title2.weight(.semibold))
                                .foregroundColor(quizVM.timeRemaining <= 10 ? .red : .primary)
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 6) {
                            Text("Question")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text("\(min(quizVM.currentIndex + 1, max(quizVM.questions.count, 1))) / \(quizVM.questions.count)")
                                .font(.title2.weight(.semibold))
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                
                // Content states
                if quizVM.isLoadingQuestions {
                    VStack(spacing: 12) {
                        ProgressView()
                        Text("Loading Questions…")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 40)
                    Spacer()
                } else if let error = quizVM.errorMessage {
                    GlassCard {
                        VStack(spacing: 12) {
                            Text(error).foregroundStyle(.red)
                            Button {
                                quizVM.startQuiz(with: selectedOptions)
                            } label: {
                                GlassButtonLabel(title: "Retry", systemImage: "arrow.clockwise")
                                    .frame(maxWidth: .infinity)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    Spacer()
                } else if quizVM.questions.isEmpty {
                    GlassCard {
                        VStack(spacing: 12) {
                            Text("No questions available.")
                            Button("Back") { dismiss() }
                                .buttonStyle(.bordered)
                        }
                    }
                    .padding(.horizontal, 16)
                    Spacer()
                } else {
                    // Question
                    GlassCard {
                        Text(quizVM.questions[quizVM.currentIndex].question)
                            .font(.title3.weight(.semibold))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding(.horizontal, 16)
                    
                    // Answers: Thin frosted tiles (choice B)
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(quizVM.questions[quizVM.currentIndex].allAnswers) { answer in
                                Button {
                                    quizVM.selectedAnswer = answer
                                } label: {
                                    HStack {
                                        Text(answer.text)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                        if quizVM.selectedAnswer?.id == answer.id {
                                            Image(systemName: "checkmark.circle.fill")
                                                .imageScale(.large)
                                        }
                                    }
                                    .padding(14)
                                    .background(
                                        .ultraThinMaterial,
                                        in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                                            .strokeBorder(
                                                (quizVM.selectedAnswer?.id == answer.id ? Color.blue : Color.white).opacity(0.35),
                                                lineWidth: quizVM.selectedAnswer?.id == answer.id ? 1.2 : 0.8
                                            )
                                    )
                                    .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 6)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 4)
                        .padding(.bottom, 8)
                    }
                    
                    // Submit Button (glass)
                    Button {
                        quizVM.submitAnswer()
                    } label: {
                        GlassButtonLabel(title: "Submit", systemImage: "paperplane.fill")
                            .frame(maxWidth: .infinity)
                            .overlay(
                                // subtle disabled overlay
                                Group {
                                    if quizVM.selectedAnswer == nil {
                                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                                            .fill(Color.black.opacity(0.05))
                                    }
                                }
                            )
                    }
                    .disabled(quizVM.selectedAnswer == nil)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 12)
                }
            }
        }
        .onAppear {
            // Only start if not already loading/started
            if quizVM.questions.isEmpty && !quizVM.isLoadingQuestions {
                quizVM.startQuiz(with: selectedOptions)
            }
        }
        .sheet(isPresented: $quizVM.isQuizCompleted) {
            ResultView(score: quizVM.score, total: quizVM.questions.count)
                .environmentObject(quizVM)
        }
        .navigationTitle("Trivia")
        .navigationBarTitleDisplayMode(.inline)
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

// Reuse glass components (copied here for file-local use)

private struct GlassCard<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .strokeBorder(.white.opacity(0.35), lineWidth: 0.7)
            )
            .shadow(color: .black.opacity(0.06), radius: 14, x: 0, y: 8)
    }
}

private struct GlassButtonLabel: View {
    let title: String
    let systemImage: String
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: systemImage)
            Text(title).fontWeight(.semibold)
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 18)
        .background(
            .ultraThinMaterial,
            in: RoundedRectangle(cornerRadius: 22, style: .continuous)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .strokeBorder(.white.opacity(0.35), lineWidth: 0.8)
        )
        .shadow(color: .black.opacity(0.08), radius: 16, x: 0, y: 8)
    }
}

#Preview {
    QuizView(selectedOptions: SelectedOptions())
        .environmentObject(QuizViewModel())
}
