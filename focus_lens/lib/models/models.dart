class InsightCard {
  final String title;
  final List<String> bullets;
  
  InsightCard({required this.title, required this.bullets});
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  
  QuizQuestion({required this.question, required this.options, required this.correctAnswerIndex});

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      question: json['question'],
      options: List<String>.from(json['options']),
      correctAnswerIndex: json['correctAnswerIndex'],
    );
  }
}

class LensData {
  final String id;
  final String sourceTitle;
  final List<InsightCard> insights;
  final List<QuizQuestion>? quiz;

  LensData({required this.id, required this.sourceTitle, required this.insights, this.quiz});
}
