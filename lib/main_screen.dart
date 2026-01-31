import 'package:flutter/material.dart';
import 'models/question.dart';
import 'data/questions_data.dart';
import 'screens/game_screen.dart';

class HomeScreen extends StatefulWidget {
  final List<String> players;

  const HomeScreen({super.key, required this.players});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Set<int> _selectedCategories = {};

  @override
  void initState() {
    super.initState();
    // Select all categories by default
    for (int i = 0; i < questionCategories.length; i++) {
      _selectedCategories.add(i);
    }
  }

  void _toggleCategory(int index) {
    setState(() {
      if (_selectedCategories.contains(index)) {
        _selectedCategories.remove(index);
      } else {
        _selectedCategories.add(index);
      }
    });
  }

  void _startGame() {
    // Collect all questions from selected categories
    final List<Question> allQuestions = [];
    for (int index in _selectedCategories) {
      allQuestions.addAll(questionCategories[index].questions);
    }
    allQuestions.shuffle();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameScreen(
          players: widget.players,
          questions: allQuestions,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'Hi ${widget.players.join(", ")}!',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[400],
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Select topics',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Check the categories you want to include',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[400],
                    ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: questionCategories.length,
                  itemBuilder: (context, index) {
                    final category = questionCategories[index];
                    final isSelected = _selectedCategories.contains(index);
                    return _CategoryCheckbox(
                      category: category,
                      isSelected: isSelected,
                      onTap: () => _toggleCategory(index),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _selectedCategories.isNotEmpty ? _startGame : null,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: Text(
                    'Start (${_selectedCategories.length} ${_selectedCategories.length == 1 ? 'topic' : 'topics'})',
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

class _CategoryCheckbox extends StatelessWidget {
  final QuestionCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryCheckbox({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: isSelected ? Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3) : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Checkbox(
                value: isSelected,
                onChanged: (_) => onTap(),
              ),
              Text(
                category.emoji,
                style: const TextStyle(fontSize: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      '${category.questions.length} questions',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[500],
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
