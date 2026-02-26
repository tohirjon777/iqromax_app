import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class OlympiadPage extends StatelessWidget {
  const OlympiadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Faol olimpiadalar',
          child: Text('Haftalik • Oylik • Mavsumiy turnirlar (fan bo\'yicha alohida)'),
        ),
        SectionCard(
          title: 'Qatnashish sharti',
          child: Text('Age/toifa + minimum XP/Level qoidalari admin tomonidan sozlanadi.'),
        ),
        SectionCard(
          title: 'Anti-cheat',
          child: Text('Vaqt limiti, random savollar, shubhali natijalarni flag qilish.'),
        ),
      ],
    );
  }
}
