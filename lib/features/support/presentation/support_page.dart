import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Yordam',
          child: Text('FAQ, Telegram support link va ticket yaratish (open/in progress/closed).'),
        ),
        SectionCard(
          title: 'Ticket namunasi',
          child: Text('Sarlavha: Live darsga kira olmadim\nHolat: in progress'),
        ),
      ],
    );
  }
}
