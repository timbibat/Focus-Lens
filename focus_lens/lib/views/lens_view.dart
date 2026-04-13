import 'package:flutter/material.dart';
import '../models/models.dart';
import '../core/theme.dart';
import '../widgets/glass_card.dart';

class LensView extends StatelessWidget {
  final LensData lens;
  
  const LensView({Key? key, required this.lens}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lens.sourceTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 100, top: 16),
          itemCount: lens.insights.length,
          itemBuilder: (context, index) {
            final insight = lens.insights[index];
            return GlassCard(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: EdgeInsets.zero,
              child: Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  iconColor: AppTheme.secondaryCyan,
                  collapsedIconColor: Colors.white,
                  title: Text(insight.title, style: Theme.of(context).textTheme.titleLarge),
                  children: insight.bullets.map<Widget>((bullet) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("• ", style: TextStyle(color: AppTheme.primaryViolet, fontSize: 18, fontWeight: FontWeight.bold)),
                        Expanded(child: Text(bullet, style: Theme.of(context).textTheme.bodyMedium)),
                      ],
                    ),
                  )).toList()..add(const SizedBox(height: 16)),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20.0), // Thumb zone
        child: FloatingActionButton.extended(
          onPressed: () {
            // Generate Quiz Logic
          },
          label: const Text('Generate Quiz', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          icon: const Icon(Icons.quiz),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
