import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/models.dart';
import '../core/theme.dart';
import '../widgets/glass_card.dart';

class QuizEngine extends StatefulWidget {
  final List<QuizQuestion> quiz;

  const QuizEngine({Key? key, required this.quiz}) : super(key: key);

  @override
  State<QuizEngine> createState() => _QuizEngineState();
}

class _QuizEngineState extends State<QuizEngine> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  List<int?> _selectedAnswers = [];

  @override
  void initState() {
    super.initState();
    _selectedAnswers = List<int?>.filled(widget.quiz.length, null);
  }

  void _onOptionSelected(int qIndex, int optionIndex) {
    if (_selectedAnswers[qIndex] != null) return; // already answered
    
    HapticFeedback.lightImpact();
    setState(() {
      _selectedAnswers[qIndex] = optionIndex;
    });

    // Auto next page after delay
    Future.delayed(const Duration(milliseconds: 800), () {
      if (_currentIndex < widget.quiz.length - 1) {
        _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Engine'),
      ),
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          onPageChanged: (idx) => setState(() => _currentIndex = idx),
          itemCount: widget.quiz.length,
          itemBuilder: (context, qIndex) {
            final question = widget.quiz[qIndex];
            final selected = _selectedAnswers[qIndex];

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Question ${qIndex + 1}/${widget.quiz.length}',
                    style: const TextStyle(color: AppTheme.secondaryCyan, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    question.question,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 24),
                  ),
                  const SizedBox(height: 32),
                  ...List.generate(question.options.length, (optIndex) {
                    Color bgColor = Colors.transparent;
                    if (selected != null) {
                      if (optIndex == question.correctAnswerIndex) {
                        bgColor = Colors.green.withOpacity(0.4);
                      } else if (optIndex == selected) {
                        bgColor = Colors.red.withOpacity(0.4);
                      }
                    }

                    return GestureDetector(
                      onTap: () => _onOptionSelected(qIndex, optIndex),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.1)),
                        ),
                        child: GlassCard(
                          margin: EdgeInsets.zero,
                          child: Text(
                            question.options[optIndex],
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                    );
                  })
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
