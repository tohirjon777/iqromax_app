import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Hisobotlar',
          child: Text('Kunlik/haftalik/oylik individual va jamoaviy reyting snapshotlari.'),
        ),
        SectionCard(
          title: 'Eksport',
          child: Text('PDF/XLSX fayllar generatsiya qilinadi va Downloads bo\'limiga tushadi.'),
        ),
      ],
    );
  }
}
