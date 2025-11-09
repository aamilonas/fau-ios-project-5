# Project 5 - Trivia App

**Name:** Angelo Milonas  
**University:** Florida Atlantic University  
**Z Number:** Z23483713  
**Date of Submission:** November 9, 2025  
**GitHub Repository:** https://github.com/FAU-Fall2025-iOS-Mobile-App/project-5-aamilonas/

---

## 📱 App Description

The Trivia App allows users to test their knowledge across multiple categories using real questions fetched from the Open Trivia Database API. Users can customize their quiz by selecting the number of questions, category, difficulty, type of questions, and a full quiz timer. The app displays one question at a time, calculates the final score, and shows the results at the end.

---

## ✅ Required Features

The following **required** functionality is completed:

- [x] User can configure quiz options before starting:
  - [x] Select number of questions
  - [x] Select category (fetched from Open Trivia DB API)
  - [x] Select difficulty (easy, medium, hard)
  - [x] Select question type (multiple choice or true/false)
- [x] App fetches trivia questions dynamically based on user selections
- [x] User can answer questions and submit an answer
- [x] User sees their total score at the end of the quiz
- [x] Score view is presented using a sheet or alert
- [x] App uses `@State`, `@ObservedObject`, `@StateObject`, and `@Published`
- [x] Data models conform to `Codable` for JSON decoding
- [x] App uses `NavigationStack` to move between screens

---

## ⭐ Optional Features

The following **optional** features are implemented:

- [x] Full-quiz timer (user selects total time for the quiz: 30 seconds → 1 hour)
- [x] Clean UI polish with colors, rounded components, and layout improvements
- [x] User’s FAU name + Z-number displayed on the home screen
- [x] Answers are shuffled and remain stable during a question
- [x] API errors are handled and shown to the user when loading fails

---

## 🧠 Development Process

1. **Architecture & Setup**  
   Created models, view models, and views using MVVM. Set up project navigation.

2. **Networking & API Integration**  
   Used `URLSession` with `async/await` to fetch trivia categories and questions from the Open Trivia Database API.  
   Parsed JSON responses using `Codable` models and mapped data into quiz-friendly structures.

3. **Quiz Flow & Logic**  
   Implemented a full-quiz timer using `Timer`. User answers are validated and score is tracked across questions.

4. **UI & User Experience**  
   Improved interface using formatted forms, pickers, gradients, and a polished “Start Trivia” button.

---

## 🎥 Video Walkthrough

<img src="Project5.GIF" width="400" alt="National Parks App Demo">

Demo shows:

- Launching the app
- Selecting quiz options
- Starting the quiz
- Answering questions
- Final score screen

---

## 🛠 Technologies Used

- Swift 5  
- SwiftUI  
- MVVM Architecture  
- URLSession + async/await  
- Codable / JSONDecoder  
- Timer  

---

## 🧾 License

```
Copyright 2025 Angelo Milonas

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at:

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```
