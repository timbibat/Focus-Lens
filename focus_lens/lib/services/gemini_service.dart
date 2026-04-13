import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/models.dart';

class GeminiService {
  late final GenerativeModel _model;

  GeminiService() {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    // Utilizing flash models dynamically 
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
    );
  }

  Future<List<InsightCard>> generateInsights(String text) async {
    final prompt = 'Summarize the following text into "Insight Cards" format. '
        'Provide a JSON list where each object has a "title" string and a "bullets" string array (5-7 bullets max). '
        'Text: $text';
    
    final content = [Content.text(prompt)];
    final response = await _model.generateContent(content);
    
    final responseText = response.text ?? '[]';
    final cleanJson = responseText.replaceAll('```json', '').replaceAll('```', '').trim();
    
    try {
      final List<dynamic> data = json.decode(cleanJson);
      return data.map((e) => InsightCard(
        title: e['title'],
        bullets: List<String>.from(e['bullets']),
      )).toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<QuizQuestion>> generateQuiz(String text) async {
    final prompt = 'Generate 5 Multiple Choice Questions based on the text. '
        'Return as JSON array of objects with "question" (string), "options" (array of 4 strings), and "correctAnswerIndex" (integer 0-3). '
        'Text: $text';

    final content = [Content.text(prompt)];
    final response = await _model.generateContent(content);

    final responseText = response.text ?? '[]';
    final cleanJson = responseText.replaceAll('```json', '').replaceAll('```', '').trim();
    
    try {
      final List<dynamic> data = json.decode(cleanJson);
      return data.map((e) => QuizQuestion.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }
}
