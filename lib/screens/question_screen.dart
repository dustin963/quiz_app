import 'package:flutter/material.dart';
import '../models/question.dart';

class QuestionScreen extends StatefulWidget {
  final QuestionCategory category;

  const QuestionScreen({super.key, required this.category});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  late List<Question> _shuffledQuestions;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _shuffledQuestions = List.from(widget.category.questions)..shuffle();
  }

  void _nextQuestion() {
    setState(() {
      if (_currentIndex < _shuffledQuestions.length - 1) {
        _currentIndex++;
      } else {
        // Reshuffle and start over
        _shuffledQuestions.shuffle();
        _currentIndex = 0;
      }
    });
  }

  void _previousQuestion() {
    setState(() {
      if (_currentIndex > 0) {
        _currentIndex--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = _shuffledQuestions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.category.emoji),
            const SizedBox(width: 8),
            Text(widget.category.name),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Progress indicator
              LinearProgressIndicator(
                value: (_currentIndex + 1) / _shuffledQuestions.length,
                backgroundColor: Colors.grey[800],
                valueColor: AlwaysStoppedAnimation<Color>(
                  Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${_currentIndex + 1} of ${_shuffledQuestions.length}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[500],
                    ),
              ),
              const Spacer(),
              // Question card
              Card(
                elevation: 8,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.category.emoji,
                        style: const TextStyle(fontSize: 48),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        question.text,
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  height: 1.4,
                                ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              // Navigation buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton.filled(
                    onPressed: _currentIndex > 0 ? _previousQuestion : null,
                    icon: const Icon(Icons.arrow_back),
                    iconSize: 32,
                    style: IconButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: _nextQuestion,
                    icon: const Icon(Icons.shuffle),
                    label: const Text('Next Question'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                    ),
                  ),
                  IconButton.filled(
                    onPressed: _nextQuestion,
                    icon: const Icon(Icons.arrow_forward),
                    iconSize: 32,
                    style: IconButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
