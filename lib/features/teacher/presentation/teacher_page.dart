import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class TeacherPage extends StatelessWidget {
  const TeacherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Dashboard',
          child: Text('Bugungi faollik, guruhlar soni, top o\'quvchilar, olimpiada natijalari.'),
        ),
        SectionCard(
          title: 'Guruhlar va o\'quvchilar',
          child: Text('Class yaratish, link/kod bilan qo\'shish, fan tanlash, progress kuzatish.'),
        ),
        SectionCard(
          title: 'Tezkor amallar',
          child: Text('Live start, duel boshlash, class mashq va hisobot eksporti (PDF/Excel).'),
        ),
      ],
    );
  }
}
