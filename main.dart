import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter & Dart Quiz',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'What is Flutter?',
      'answers': [
        'A database',
        'Google\'s UI toolkit',
        'A browser',
        'An operating system',
      ],
      'correct': 1,
    },
    {
      'question': 'Which language is used by Flutter?',
      'answers': ['Java', 'Python', 'Dart', 'Kotlin'],
      'correct': 2,
    },
    {
      'question': 'What is a Widget in Flutter?',
      'answers': ['Database', 'UI Building Block', 'Compiler', 'Server'],
      'correct': 1,
    },
    {
      'question': 'Who developed Flutter?',
      'answers': ['Microsoft', 'Apple', 'Google', 'Meta'],
      'correct': 2,
    },
    {
      'question': 'Which widget is used for layouts in Flutter?',
      'answers': ['Column', 'Database', 'HTTP', 'Function'],
      'correct': 0,
    },
  ];

  void answerQuestion(int selectedIndex) {
    if (selectedIndex == questions[currentQuestion]['correct']) {
      score++;
    }

    setState(() {
      currentQuestion++;
    });
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool quizFinished = currentQuestion >= questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter & Dart Quiz'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: quizFinished
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Quiz Completed!',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Your Score: $score / ${questions.length}',
                      style: TextStyle(fontSize: 22),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: restartQuiz,
                      child: const Text('Restart Quiz'),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      questions[currentQuestion]['question'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 30),
                    ...(questions[currentQuestion]['answers'] as List<String>)
                        .asMap()
                        .entries
                        .map(
                          (entry) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: SizedBox(
                              width: 300,
                              child: ElevatedButton(
                                onPressed: () => answerQuestion(entry.key),
                                child: Text(entry.value),
                              ),
                            ),
                          ),
                        ),
                  ],
                ),
        ),
      ),
    );
  }
}
