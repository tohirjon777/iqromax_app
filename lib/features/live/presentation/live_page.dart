import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class LivePage extends StatelessWidget {
  const LivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Jadval',
          child: Text('Keyingi dars: 18:30 • Push/Telegram eslatma: 10 daqiqa oldin'),
        ),
        SectionCard(
          title: 'Live Classroom',
          child: Text(
            'Teacher: video/audio yoki audio-only. Student: audio + push-to-talk. Bola video: OFF.',
          ),
        ),
        SectionCard(
          title: 'Abakus simulator',
          child: Text('Open Abacus tugmasi orqali real-time sinxron ko\'rsatish.'),
        ),
        SectionCard(
          title: 'Sinf musobaqasi',
          child: Text('Duel yoki class mode, real-time scoreboard va XP qoidasiga binoan mukofot.'),
        ),
      ],
    );
  }
}
