import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class ReferralPage extends StatelessWidget {
  const ReferralPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Referral link va kod',
          child: SelectableText('https://iqromax.app/r/USTOZ25 • KOD: USTOZ25'),
        ),
        SectionCard(
          title: 'Bonuslar',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Pending: 56 000 so\'m'),
              Text('Confirmed: 132 000 so\'m'),
              SizedBox(height: 8),
              Text('1-yil: 25% • 2-yil: 15% • 3-yil: 5%'),
            ],
          ),
        ),
        SectionCard(
          title: 'Taklif qilinganlar',
          child: Text('Ali (registered), Laylo (topup), Akbar (spent)'),
        ),
      ],
    );
  }
}
