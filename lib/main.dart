import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

// ---------------------------------------------------------------------------
// Data Model & Question Bank (kept separate from widgets)
// ---------------------------------------------------------------------------

/// Model representing a single multiple-choice question.
class Question {
  final String text;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const Question({
    required this.text,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });
}

/// Ten verified Flutter & Dart multiple-choice questions.
const List<Question> quizQuestions = [
  Question(
    text: 'Which programming language is used to write Flutter apps?',
    options: ['Kotlin', 'Dart', 'Swift', 'JavaScript'],
    answerIndex: 1,
    explanation: 'Flutter apps are written in Dart, developed by Google.',
  ),
  Question(
    text: 'What is the fundamental building block of a Flutter UI?',
    options: ['Widget', 'Fragment', 'Activity', 'Storyboard'],
    answerIndex: 0,
    explanation: 'Everything on screen in Flutter is built from widgets.',
  ),
  Question(
    text: 'Which widget class holds mutable state that can update the UI?',
    options: ['StatelessWidget', 'Container', 'StatefulWidget', 'Text'],
    answerIndex: 2,
    explanation: 'StatefulWidget pairs with a State object to track changes.',
  ),
  Question(
    text: 'Which method tells Flutter to rebuild the UI after state changes?',
    options: ['rebuild()', 'setState()', 'refresh()', 'updateUI()'],
    answerIndex: 1,
    explanation: 'Calling setState() schedules a rebuild of that State widget.',
  ),
  Question(
    text: 'Which layout widget arranges its children vertically?',
    options: ['Column', 'Row', 'Stack', 'Wrap'],
    answerIndex: 0,
    explanation: 'Column lays out children top-to-bottom along a vertical axis.',
  ),
  Question(
    text: 'Which call opens a new screen on top of the navigation stack?',
    options: [
      'Screen.open()',
      'Route.show()',
      'Navigator.pop()',
      'Navigator.push()',
    ],
    answerIndex: 3,
    explanation: 'Navigator.push() pushes a new Route onto the stack.',
  ),
  Question(
    text: 'Which keyword marks a widget as a compile-time constant?',
    options: ['static', 'final', 'const', 'late'],
    answerIndex: 2,
    explanation: 'Using const avoids unnecessary widget rebuilds.',
  ),
  Question(
    text: 'Which widget builds a long scrollable list lazily on demand?',
    options: ['Column', 'ListView.builder', 'SizedBox', 'Card'],
    answerIndex: 1,
    explanation: 'ListView.builder creates only the items visible on screen.',
  ),
  Question(
    text: 'In Dart, what does the type int? represent?',
    options: [
      'A nullable integer',
      'An unsigned integer',
      'A constant integer',
      'A list of integers',
    ],
    answerIndex: 0,
    explanation: 'The ? suffix allows the variable to hold either an int or null.',
  ),
  Question(
    text: 'Which function converts text to a double without throwing errors?',
    options: [
      'double.parse()',
      'double.cast()',
      'double.from()',
      'double.tryParse()',
    ],
    answerIndex: 3,
    explanation: 'double.tryParse() returns null instead of crashing on bad text.',
  ),
];

// ---------------------------------------------------------------------------
// App Root & Quiz Screen
// ---------------------------------------------------------------------------

/// Root widget configuring the Material 3 theme and initial screen.
class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF059669),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const QuizPage(),
    );
  }
}

/// Interactive 10-question quiz with live scoring, feedback, and results screen.
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedIndex;

  bool get _isFinished => _currentIndex >= quizQuestions.length;
  bool get _hasAnswered => _selectedIndex != null;

  void _selectOption(int optionIndex) {
    // Prevent double-scoring by ignoring taps once an answer is chosen.
    if (_selectedIndex != null) return;

    setState(() {
      _selectedIndex = optionIndex;
      if (optionIndex == quizQuestions[_currentIndex].answerIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      _currentIndex++;
      _selectedIndex = null;
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isFinished) {
      return _ResultsScreen(
        score: _score,
        total: quizQuestions.length,
        onRestart: _restartQuiz,
      );
    }

    final question = quizQuestions[_currentIndex];
    final isLastQuestion = _currentIndex == quizQuestions.length - 1;
    final progress = (_currentIndex + (_hasAnswered ? 1 : 0)) /
        quizQuestions.length;
    final isCorrect = _selectedIndex == question.answerIndex;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: Text(
          'Question ${_currentIndex + 1} of ${quizQuestions.length}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0F172A),
        surfaceTintColor: Colors.transparent,
        elevation: 0.5,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Progress bar & live score row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'PROGRESS',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD1FAE5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Score: $_score',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF065F46),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFE2E8F0),
                      color: const Color(0xFF059669),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Question card
                  Card(
                    elevation: 2,
                    shadowColor: const Color(0x140F172A),
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        question.text,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          height: 1.35,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Answer options
                  for (var i = 0; i < question.options.length; i++) ...[
                    _OptionTile(
                      label: String.fromCharCode(65 + i),
                      text: question.options[i],
                      isSelected: _selectedIndex == i,
                      isCorrectOption: i == question.answerIndex,
                      hasAnswered: _hasAnswered,
                      onTap: () => _selectOption(i),
                    ),
                    const SizedBox(height: 10),
                  ],

                  // Feedback banner after selecting an option
                  if (_hasAnswered) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isCorrect
                            ? const Color(0xFFECFDF5)
                            : const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isCorrect
                              ? const Color(0xFF6EE7B7)
                              : const Color(0xFFFCA5A5),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            isCorrect
                                ? Icons.check_circle_outline
                                : Icons.cancel_outlined,
                            color: isCorrect
                                ? const Color(0xFF059669)
                                : const Color(0xFFDC2626),
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isCorrect ? 'Correct!' : 'Not quite right',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: isCorrect
                                        ? const Color(0xFF065F46)
                                        : const Color(0xFF991B1B),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  question.explanation,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF334155),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _nextQuestion,
                      icon: Icon(
                        isLastQuestion
                            ? Icons.emoji_events_outlined
                            : Icons.arrow_forward,
                        size: 18,
                      ),
                      label: Text(
                        isLastQuestion ? 'See Results' : 'Next Question',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF059669),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Styled answer option card showing green/red feedback after selection.
class _OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final bool isSelected;
  final bool isCorrectOption;
  final bool hasAnswered;
  final VoidCallback onTap;

  const _OptionTile({
    required this.label,
    required this.text,
    required this.isSelected,
    required this.isCorrectOption,
    required this.hasAnswered,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = Colors.white;
    Color borderColor = const Color(0xFFE2E8F0);
    Color badgeBg = const Color(0xFFF1F5F9);
    Color badgeText = const Color(0xFF334155);
    IconData? trailingIcon;
    Color? trailingColor;

    if (hasAnswered) {
      if (isCorrectOption) {
        bgColor = const Color(0xFFECFDF5);
        borderColor = const Color(0xFF10B981);
        badgeBg = const Color(0xFF059669);
        badgeText = Colors.white;
        trailingIcon = Icons.check_circle;
        trailingColor = const Color(0xFF059669);
      } else if (isSelected) {
        bgColor = const Color(0xFFFEF2F2);
        borderColor = const Color(0xFFEF4444);
        badgeBg = const Color(0xFFDC2626);
        badgeText = Colors.white;
        trailingIcon = Icons.cancel;
        trailingColor = const Color(0xFFDC2626);
      }
    }

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: hasAnswered ? null : onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: borderColor,
              width: hasAnswered && (isCorrectOption || isSelected) ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: badgeText,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
              if (trailingIcon != null)
                Icon(trailingIcon, color: trailingColor, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

/// Summary screen showing the final score, message, and Restart button.
class _ResultsScreen extends StatelessWidget {
  final int score;
  final int total;
  final VoidCallback onRestart;

  const _ResultsScreen({
    required this.score,
    required this.total,
    required this.onRestart,
  });

  String get _headline {
    final ratio = score / total;
    if (ratio == 1.0) return 'Perfect Score!';
    if (ratio >= 0.8) return 'Great Job!';
    if (ratio >= 0.5) return 'Nice Effort!';
    return 'Keep Practicing!';
  }

  String get _message {
    final ratio = score / total;
    if (ratio == 1.0) return 'You nailed every single Flutter & Dart question.';
    if (ratio >= 0.8) return 'You have a strong grasp of Flutter fundamentals.';
    if (ratio >= 0.5) return 'Good progress — try again to beat your score.';
    return 'Review the explanations and give it another shot.';
  }

  @override
  Widget build(BuildContext context) {
    final percent = ((score / total) * 100).round();

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'Quiz Results',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0F172A),
        surfaceTintColor: Colors.transparent,
        elevation: 0.5,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 3,
                shadowColor: const Color(0x1A0F172A),
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: const BoxDecoration(
                          color: Color(0xFFD1FAE5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.emoji_events,
                          size: 48,
                          color: Color(0xFF059669),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        _headline,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 18,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '$score / $total',
                              style: const TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF059669),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$percent% Accuracy',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: onRestart,
                          icon: const Icon(Icons.refresh, size: 20),
                          label: const Text(
                            'Try Again',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF059669),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
