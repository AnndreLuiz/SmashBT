import 'package:flutter/material.dart';

import '../../core/widgets/main_layout.dart';

import '../ranking/ranking_page.dart';

import '../../services/app_data.dart';

import '../players/players_page.dart';

import '../super8/super8_page.dart';

import '../tournaments/tournaments_page.dart';
import '../tournaments/tournament_model.dart';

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

      case 4:
        return const RankingPage();

      default:
        return dashboardContent();
    }
  }

  int get totalPlayers {
    return AppData.players.length;
  }

  int get totalTournaments {
    return AppData.tournaments.length;
  }

  int get totalMatches {
    int total = 0;

    for (final tournament in AppData.tournaments) {
      total += tournament.matches.length;
    }

    return total;
  }

  List<Map<String, dynamic>> get latestMatches {
    final List<Map<String, dynamic>> matches = [];

    for (final tournament in AppData.tournaments) {
      for (final match in tournament.matches) {
        if (match.finished) {
          matches.add({
            'tournament': tournament.name,
            'match':
                '${match.teamA} ${match.scoreA} x ${match.scoreB} ${match.teamB}',
          });
        }
      }
    }

    return matches.reversed.take(5).toList();
  }

  List<Map<String, dynamic>> get nextMatches {
    final List<Map<String, dynamic>> matches = [];

    for (final tournament in AppData.tournaments) {
      for (final match in tournament.matches) {
        if (!match.finished) {
          matches.add({
            'tournament': tournament.name,
            'match': '${match.teamA} VS ${match.teamB}',
          });
        }
      }
    }

    return matches.take(5).toList();
  }

  Widget dashboardContent() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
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
                dashboardCard(
                  title: 'Torneios Ativos',
                  value: totalTournaments.toString(),
                  icon: Icons.emoji_events,
                ),

                const SizedBox(width: 16),

                dashboardCard(
                  title: 'Jogadores',
                  value: totalPlayers.toString(),
                  icon: Icons.people,
                ),

                const SizedBox(width: 16),

                dashboardCard(
                  title: 'Partidas',
                  value: totalMatches.toString(),
                  icon: Icons.sports_tennis,
                ),
              ],
            ),

            const SizedBox(height: 32),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: dashboardSection(
                    title: 'Últimas Partidas',
                    child: latestMatches.isEmpty
                        ? emptyText()
                        : Column(
                            children: latestMatches
                                .map(
                                  (item) => dashboardMatchCard(
                                    item['tournament'],
                                    item['match'],
                                    true,
                                  ),
                                )
                                .toList(),
                          ),
                  ),
                ),

                const SizedBox(width: 24),

                Expanded(
                  child: dashboardSection(
                    title: 'Próximos Jogos',
                    child: nextMatches.isEmpty
                        ? emptyText()
                        : Column(
                            children: nextMatches
                                .map(
                                  (item) => dashboardMatchCard(
                                    item['tournament'],
                                    item['match'],
                                    false,
                                  ),
                                )
                                .toList(),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget emptyText() {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Text('Nenhuma informação'),
    );
  }

  Widget dashboardSection({required String title, required Widget child}) {
    return Container(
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
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          child,
        ],
      ),
    );
  }

  Widget dashboardMatchCard(String tournament, String match, bool finished) {
    return Card(
      child: ListTile(
        leading: Icon(
          finished ? Icons.check_circle : Icons.schedule,
          color: finished ? Colors.green : Colors.orange,
        ),
        title: Text(match),
        subtitle: Text(tournament),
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

  Widget dashboardCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        height: 150,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 32, color: const Color(0xFFFFD54F)),

            const Spacer(),

            Text(
              value,
              style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
