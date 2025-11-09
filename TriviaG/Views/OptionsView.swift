//
//  OptionsView.swift
//  TriviaG
//
//  Created by Angelo Milonas on 11/9/25.
//

import SwiftUI

@main
struct TriviaGApp: App {
    @StateObject private var optionsVM = OptionsViewModel()
    @StateObject private var quizVM = QuizViewModel()
    
    var body: some Scene {
        WindowGroup {
            OptionsView()
                .environmentObject(optionsVM)
                .environmentObject(quizVM)
        }
    }
}

struct OptionsView: View {
    @EnvironmentObject var optionsVM: OptionsViewModel
    @EnvironmentObject var quizVM: QuizViewModel
    
    private let difficultyOptions = ["easy", "medium", "hard"]
    private let typeOptions = ["multiple", "boolean"]
    
    /// Duration presets (label → seconds)
    private let durationOptions: [(label: String, seconds: Int)] = [
        ("30 seconds", 30),
        ("1 minute", 60),
        ("3 minutes", 180),
        ("5 minutes", 300),
        ("10 minutes", 600),
        ("15 minutes", 900),
        ("30 minutes", 1800),
        ("1 hour", 3600)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Soft background color for polish
                LinearGradient(
                    colors: [Color(.systemMint).opacity(0.15), Color(.systemBackground)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                Form {
                    // Title Section with your name & Z#
                    Section {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Trivia Game")
                                .font(.title.bold())
                            Text("Angelo Milonas — Z2348373")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                    
                    Section(header: Text("Number of Questions")) {
                        Picker("Amount", selection: $optionsVM.selectedOptions.amount) {
                            ForEach(5...50, id: \.self) { number in
                                Text("\(number)").tag(number)
                            }
                        }
                    }
                    
                    Section(header: Text("Select Category")) {
                        if optionsVM.isLoadingCategories {
                            ProgressView("Loading Categories…")
                        } else if let error = optionsVM.errorMessage {
                            Text(error).foregroundStyle(.red)
                        } else {
                            Picker("Category", selection: Binding(
                                get: { optionsVM.selectedOptions.category },
                                set: { optionsVM.selectedOptions.category = $0 }
                            )) {
                                Text("Any Category").tag(TriviaCategory?.none)
                                ForEach(optionsVM.categories) { category in
                                    Text(category.name).tag(TriviaCategory?.some(category))
                                }
                            }
                        }
                    }
                    
                    Section(header: Text("Difficulty")) {
                        Picker("Difficulty", selection: $optionsVM.selectedOptions.difficulty) {
                            Text("Any").tag(String?.none)
                            ForEach(difficultyOptions, id: \.self) { diff in
                                Text(diff.capitalized).tag(String?.some(diff))
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    
                    Section(header: Text("Select Type")) {
                        Picker("Type", selection: $optionsVM.selectedOptions.type) {
                            Text("Any").tag(String?.none)
                            ForEach(typeOptions, id: \.self) { t in
                                Text(t == "boolean" ? "True or False" : "Multiple Choice")
                                    .tag(String?.some(t))
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    
                    Section(header: Text("Timer Duration")) {
                        Picker("Duration", selection: $optionsVM.selectedOptions.quizDurationSeconds) {
                            ForEach(durationOptions, id: \.seconds) { item in
                                Text(item.label).tag(item.seconds)
                            }
                        }
                    }
                    
                    // Start Button (Simple, with color)
                    Section {
                        NavigationLink(
                            destination: QuizView(selectedOptions: optionsVM.selectedOptions)
                                .onAppear { quizVM.startQuiz(with: optionsVM.selectedOptions) }
                        ) {
                            Text("Start Quiz")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.white)
                        }
                        .listRowBackground(Color.accentColor)
                        .disabled(!optionsVM.canStartQuiz())
                    }
                }
                .scrollContentBackground(.automatic)
            }
            .navigationTitle("Trivia Game")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    OptionsView()
        .environmentObject(OptionsViewModel())
        .environmentObject(QuizViewModel())
}
