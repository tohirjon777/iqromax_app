import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class DownloadsPage extends StatelessWidget {
  const DownloadsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Offline cache',
          child: Text('Profil, oxirgi natijalar va yuklangan PDF fayllar offline ochiladi.'),
        ),
        SectionCard(
          title: 'Yuklangan fayllar',
          child: Text('• progress_report.pdf\n• class_results.xlsx\n• olympiad_certificate.pdf'),
        ),
      ],
    );
  }
}
