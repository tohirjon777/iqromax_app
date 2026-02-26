import 'package:flutter/material.dart';

import '../../../shared/widgets/section_card.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SectionCard(
          title: 'Balans',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Joriy balans: 245 000 so\'m'),
              SizedBox(height: 8),
              Text('Status: verified device + phone'),
            ],
          ),
        ),
        SectionCard(
          title: 'Top-up & Spend',
          child: Text(
            'Payment provider: Click/Payme/Stripe. Holatlar: initiated, paid, failed, refunded.',
          ),
        ),
        SectionCard(
          title: 'Payout',
          child: Text(
            'Payout flow: summa + karta + SMS OTP -> pending/processing/paid/rejected.',
          ),
        ),
      ],
    );
  }
}
