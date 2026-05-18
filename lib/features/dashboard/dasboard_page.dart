import 'package:flutter/material.dart';

import '../../core/widgets/main_layout.dart';

import '../players/players_page.dart';
import '../tournaments/tournaments_page.dart';

import '../super8/super8_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  Widget currentPage() {
    switch (selectedIndex) {
      case 1:
        return const PlayersPage();

      case 2:
        return const TournamentsPage();

      case 3:
        return const Super8Page();

      default:
        return dashboardContent();
    }
  }

  Widget dashboardContent() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dashboard',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              dashboardCard(title: 'Torneios Ativos', value: '0'),

              const SizedBox(width: 16),

              dashboardCard(title: 'Jogadores', value: '0'),

              const SizedBox(width: 16),

              dashboardCard(title: 'Partidas', value: '0'),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      selectedIndex: selectedIndex,
      onSelect: (index) {
        setState(() {
          selectedIndex = index;
        });
      },
      child: currentPage(),
    );
  }

  Widget dashboardCard({required String title, required String value}) {
    return Expanded(
      child: Container(
        height: 140,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ),

            const Spacer(),

            Text(
              value,
              style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
