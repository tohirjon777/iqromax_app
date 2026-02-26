import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class ParentPage extends StatelessWidget {
  const ParentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Farzandlar',
          child: Text('Link/kod orqali bog\'langan profillar: 2 ta'),
        ),
        SectionCard(
          title: 'Progress ko\'rinishi',
          child: Text('Aniqlik, tezlik, streak va level dinamikasi (grafiklar uchun joy).'),
        ),
        SectionCard(
          title: 'Muhim cheklov',
          child: Text('Parent UI ichida to\'lov tugmasi yo\'q.'),
        ),
      ],
    );
  }
}
