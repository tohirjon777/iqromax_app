import 'package:flutter/material.dart';

import '../../../core/profile_role.dart';
import '../../downloads/presentation/downloads_page.dart';
import '../../live/presentation/live_page.dart';
import '../../olympiad/presentation/olympiad_page.dart';
import '../../parent/presentation/parent_page.dart';
import '../../practice/presentation/practice_page.dart';
import '../../referral/presentation/referral_page.dart';
import '../../reports/presentation/reports_page.dart';
import '../../support/presentation/support_page.dart';
import '../../teacher/presentation/teacher_page.dart';
import '../../wallet/presentation/wallet_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  ProfileRole _role = ProfileRole.student;
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = _tabsForRole(_role);

    return Scaffold(
      appBar: AppBar(
        title: Text('IQROMAX • ${_role.title}'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<ProfileRole>(
                value: _role,
                borderRadius: BorderRadius.circular(12),
                items: ProfileRole.values
                    .map(
                      (role) => DropdownMenuItem<ProfileRole>(
                        value: role,
                        child: Text(role.title),
                      ),
                    )
                    .toList(),
                onChanged: (role) {
                  if (role == null) return;
                  setState(() {
                    _role = role;
                    _index = 0;
                  });
                },
              ),
            ),
          ),
        ],
      ),
      body: tabs[_index].page,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: [
          for (final tab in tabs)
            NavigationDestination(icon: Icon(tab.icon), label: tab.label),
        ],
      ),
    );
  }

  List<_ShellTab> _tabsForRole(ProfileRole role) {
    switch (role) {
      case ProfileRole.student:
        return const [
          _ShellTab('Practice', Icons.calculate, PracticePage()),
          _ShellTab('Olympiad', Icons.emoji_events, OlympiadPage()),
          _ShellTab('Wallet', Icons.account_balance_wallet, WalletPage()),
          _ShellTab('Referral', Icons.group_add, ReferralPage()),
          _ShellTab('Live', Icons.live_tv, LivePage()),
          _ShellTab('Yuklamalar', Icons.download, DownloadsPage()),
          _ShellTab('Support', Icons.support_agent, SupportPage()),
        ];
      case ProfileRole.parent:
        return const [
          _ShellTab('Farzand', Icons.family_restroom, ParentPage()),
          _ShellTab('Hisobot', Icons.insights, ReportsPage()),
          _ShellTab('Referral', Icons.group_add, ReferralPage()),
          _ShellTab('Yuklamalar', Icons.download, DownloadsPage()),
          _ShellTab('Support', Icons.support_agent, SupportPage()),
        ];
      case ProfileRole.teacher:
        return const [
          _ShellTab('Dashboard', Icons.dashboard, TeacherPage()),
          _ShellTab('Live', Icons.video_call, LivePage()),
          _ShellTab('Wallet', Icons.account_balance_wallet, WalletPage()),
          _ShellTab('Hisobot', Icons.description, ReportsPage()),
          _ShellTab('Referral', Icons.group_add, ReferralPage()),
          _ShellTab('Yuklamalar', Icons.download, DownloadsPage()),
          _ShellTab('Support', Icons.support_agent, SupportPage()),
        ];
    }
  }
}

class _ShellTab {
  const _ShellTab(this.label, this.icon, this.page);

  final String label;
  final IconData icon;
  final Widget page;
}
