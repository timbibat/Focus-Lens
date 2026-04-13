import 'dart:convert';
import 'package:hive/hive.dart';
import '../models/models.dart';

class StorageService {
  static const String boxName = 'lens_vault';
  late Box _box;

  Future<void> init() async {
    _box = await Hive.openBox(boxName);
  }

  Future<void> saveLens(LensData lens) async {
    final data = {
      'id': lens.id,
      'sourceTitle': lens.sourceTitle,
      'insights': lens.insights.map((e) => {'title': e.title, 'bullets': e.bullets}).toList(),
      'quiz': lens.quiz?.map((e) => {
        'question': e.question, 
        'options': e.options, 
        'correctAnswerIndex': e.correctAnswerIndex
      }).toList(),
    };
    await _box.put(lens.id, json.encode(data));
  }

  List<LensData> getSavedLenses() {
    final List<LensData> lenses = [];
    for (var key in _box.keys) {
      final String jsonStr = _box.get(key);
      try {
        final Map<String, dynamic> data = json.decode(jsonStr);
        final insightsData = List<dynamic>.from(data['insights']);
        final List<InsightCard> insights = insightsData.map((e) => InsightCard(
          title: e['title'],
          bullets: List<String>.from(e['bullets']),
        )).toList();
        
        List<QuizQuestion>? quiz;
        if (data['quiz'] != null) {
          final quizData = List<dynamic>.from(data['quiz']);
          quiz = quizData.map((e) => QuizQuestion.fromJson(e)).toList();
        }

        lenses.add(LensData(
          id: data['id'],
          sourceTitle: data['sourceTitle'],
          insights: insights,
          quiz: quiz,
        ));
      } catch (e) {
        // Skip corrupted data
      }
    }
    return lenses;
  }
}
