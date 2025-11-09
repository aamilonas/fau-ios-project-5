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
        ZStack {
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
            
            VStack(spacing: 20) {
                GlassCard {
                    VStack(spacing: 8) {
                        Text("Quiz Completed!")
                            .font(.largeTitle.bold())
                        Text("Your Score")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                        Text("\(score) / \(total)")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(scoreColor)
                            .padding(.top, 4)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                
                VStack(spacing: 12) {
                    Button {
                        quizVM.resetQuiz()
                        dismiss()
                    } label: {
                        GlassButtonLabel(title: "Play Again", systemImage: "arrow.clockwise.circle.fill")
                            .frame(maxWidth: .infinity)
                    }
                    
                    Button {
                        quizVM.resetQuiz()
                        dismiss()
                    } label: {
                        GlassButtonLabel(title: "Back to Home", systemImage: "house.fill")
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding(.horizontal, 16)
            }
            .padding(.bottom, 12)
        }
    }
    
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

// Reuse glass components (file-local)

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
    ResultView(score: 3, total: 5)
        .environmentObject(QuizViewModel())
}
