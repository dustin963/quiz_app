class Question {
  final String text;
  final String category;
  final bool involvesOtherPlayer; // Uses {other} placeholder

  const Question({
    required this.text,
    required this.category,
    this.involvesOtherPlayer = false,
  });
}

class QuestionCategory {
  final String name;
  final String emoji;
  final String description;
  final List<Question> questions;

  const QuestionCategory({
    required this.name,
    required this.emoji,
    required this.description,
    required this.questions,
  });
}
