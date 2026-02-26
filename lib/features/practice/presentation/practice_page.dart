import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';
import '../domain/practice_generator.dart';
import '../domain/practice_question.dart';

class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {
  final _generator = PracticeGenerator();
  final _controller = TextEditingController();

  int _level = 1;
  int _xp = 0;
  int _streak = 0;
  int _attempts = 0;
  int _correct = 0;
  late PracticeQuestion _question;

  int get _accuracy => _attempts == 0 ? 100 : ((_correct / _attempts) * 100).round();

  @override
  void initState() {
    super.initState();
    _question = _generator.next(level: _level, accuracyPercent: _accuracy);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SectionCard(
          title: 'Progress',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(label: Text('Level $_level')),
              Chip(label: Text('XP $_xp')),
              Chip(label: Text('Accuracy $_accuracy%')),
              Chip(label: Text('Streak $_streak')),
            ],
          ),
        ),
        SectionCard(
          title: 'Cheksiz generator',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _question.expression,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Javobni kiriting',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _submit,
                child: const Text('Tasdiqlash'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _submit() {
    final value = int.tryParse(_controller.text.trim());
    if (value == null) return;

    final isCorrect = value == _question.answer;
    setState(() {
      _attempts += 1;
      if (isCorrect) {
        _correct += 1;
        _streak += 1;
        _xp += 10 + _streak;
      } else {
        _streak = 0;
      }

      final newLevel = (_xp ~/ 100) + 1;
      if (newLevel > _level) _level = newLevel;

      _question = _generator.next(level: _level, accuracyPercent: _accuracy);
      _controller.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isCorrect ? 'To\'g\'ri! +XP' : 'Xato, qayta urinib ko\'ring')),
    );
  }
}
