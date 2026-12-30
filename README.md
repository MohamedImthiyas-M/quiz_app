# Flutter Quiz App

![Flutter](https://img.shields.io/badge/Flutter-Material%203-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Project](https://img.shields.io/badge/InternCircle-Project%2005-059669)

A 10-question multiple-choice Flutter & Dart quiz app with a separate `Question` data model, progress bar, instant green/red answer feedback, explanations, scoring, a results summary screen, and a **Try Again** restart loop.

## Preview

<!-- Upload your screenshots to the repo root with NO spaces: question.png and results.png -->
<p align="center">
  <img src="Screenshot_1.png" alt="Quiz question screen" width="280" />
  &nbsp;&nbsp;
  <img src="Screenshot_2.png" alt="Quiz results screen" width="280" />
</p>

## Features

- Separate `Question` data model and 10-question list (`quizQuestions`)
- Live `LinearProgressIndicator` and score pill updated on each question
- Instant visual feedback: highlights the **correct answer in green** and a **wrong choice in red**, plus a short explanation banner
- Prevents double-scoring by disabling option taps once answered (`int? _selectedIndex`)
- **Next Question** button advances through all 10 questions and transitions to **See Results** on the last item
- Results screen displays score out of 10, accuracy percentage, feedback message, and a **Try Again** button that resets all state
- Zero third-party package dependencies (runs directly in DartPad)

## Question List

| # | Question | Correct Answer |
| :---: | :--- | :--- |
| 1 | Which programming language is used to write Flutter apps? | `Dart` |
| 2 | What is the fundamental building block of a Flutter UI? | `Widget` |
| 3 | Which widget class holds mutable state that can update the UI? | `StatefulWidget` |
| 4 | Which method tells Flutter to rebuild the UI after state changes? | `setState()` |
| 5 | Which layout widget arranges its children vertically? | `Column` |
| 6 | Which call opens a new screen on top of the navigation stack? | `Navigator.push()` |
| 7 | Which keyword marks a widget as a compile-time constant? | `const` |
| 8 | Which widget builds a long scrollable list lazily on demand? | `ListView.builder` |
| 9 | In Dart, what does the type `int?` represent? | `A nullable integer` |
| 10 | Which function converts text to a double without throwing errors? | `double.tryParse()` |

## Project Structure

```text
quiz_app/
├── lib/
│   └── main.dart             # Complete Flutter Quiz App (DartPad-ready)
├── analysis_options.yaml     # Flutter lint configuration
├── pubspec.yaml              # Package metadata & SDK constraints
├── question.png              # Question screen screenshot (no spaces!)
├── results.png               # Results screen screenshot (no spaces!)
└── README.md                 # Project documentation & question bank
```

## Run in DartPad

1. Open [dartpad.dev](https://dartpad.dev) and select **New** → **Flutter**.
2. Replace the sample code with the contents of [`lib/main.dart`](lib/main.dart).
3. Click **Run**.

## Run Locally

```bash
git clone https://github.com/MohamedImthiyas-M/quiz_app.git
cd quiz_app
flutter pub get
flutter run
```

## Requirements Checklist

- [x] `Question` model class and separate list of 10 questions
- [x] `Next Question` button and `LinearProgressIndicator`
- [x] Green/red feedback for correct and wrong answers
- [x] Taps disabled after answering (prevents double-scoring)
- [x] Results screen with score, message, and **Try Again** restart button
