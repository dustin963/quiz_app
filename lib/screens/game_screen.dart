import 'dart:math';
import 'package:flutter/material.dart';
import '../models/question.dart';

class GameScreen extends StatefulWidget {
  final List<String> players;
  final List<Question> questions;

  const GameScreen({
    super.key,
    required this.players,
    required this.questions,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int _currentQuestionIndex = 0;
  int _currentPlayerIndex = 0;
  final Random _random = Random();

  void _nextQuestion() {
    setState(() {
      _currentPlayerIndex = (_currentPlayerIndex + 1) % widget.players.length;
      if (_currentQuestionIndex < widget.questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        // Reshuffle and start over
        widget.questions.shuffle();
        _currentQuestionIndex = 0;
      }
    });
  }

  String _getOtherPlayer(String currentPlayer) {
    // Get a random player that is not the current player
    final otherPlayers = widget.players.where((p) => p != currentPlayer).toList();
    if (otherPlayers.isEmpty) return currentPlayer;
    return otherPlayers[_random.nextInt(otherPlayers.length)];
  }

  String _formatQuestion(Question question, String currentPlayer) {
    if (question.involvesOtherPlayer) {
      final otherPlayer = _getOtherPlayer(currentPlayer);
      return question.text.replaceAll('{other}', otherPlayer);
    }
    return question.text;
  }

  @override
  Widget build(BuildContext context) {
    final currentPlayer = widget.players[_currentPlayerIndex];
    final currentQuestion = widget.questions[_currentQuestionIndex];
    final questionText = _formatQuestion(currentQuestion, currentPlayer);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(''),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Player name at top
              const Spacer(flex: 1),
              Text(
                currentPlayer,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'It\'s your turn',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[500],
                    ),
              ),
              const Spacer(flex: 2),
              // Question in the middle (italic)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  questionText,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontStyle: FontStyle.italic,
                        height: 1.5,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              const Spacer(flex: 3),
              // Forward button
              SizedBox(
                width: double.infinity,
                height: 64,
                child: FilledButton.icon(
                  onPressed: _nextQuestion,
                  icon: const Icon(Icons.arrow_forward, size: 28),
                  label: const Text('Next'),
                  style: FilledButton.styleFrom(
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
