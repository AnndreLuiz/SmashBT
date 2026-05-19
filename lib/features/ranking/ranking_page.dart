import 'package:flutter/material.dart';

import '../../services/app_data.dart';

class RankingPage extends StatefulWidget {
  const RankingPage({super.key});

  @override
  State<RankingPage> createState() => _RankingPageState();
}

class _RankingPageState extends State<RankingPage> {
  @override
  Widget build(BuildContext context) {
    final ranking = [...AppData.rankingPlayers];

    ranking.sort((a, b) => b.points.compareTo(a.points));

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ranking Geral',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              dashboardCard(
                'Temporadas',
                AppData.seasons.length.toString(),
                Icons.calendar_month,
              ),

              const SizedBox(width: 16),

              dashboardCard(
                'Jogadores',
                ranking.length.toString(),
                Icons.people,
              ),

              const SizedBox(width: 16),

              dashboardCard(
                'Top 1',
                ranking.isEmpty ? '-' : ranking.first.player,
                Icons.emoji_events,
              ),
            ],
          ),

          const SizedBox(height: 32),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListView.builder(
                itemCount: ranking.length,
                itemBuilder: (context, index) {
                  final player = ranking[index];

                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFFFFD54F),
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      title: Text(player.player),

                      subtitle: Text(
                        'Títulos: ${player.titles} • Finais: ${player.finals}',
                      ),

                      trailing: Text(
                        '${player.points} pts',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget dashboardCard(String title, String value, IconData icon) {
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
            Icon(icon, size: 32, color: const Color(0xFFFFD54F)),

            const Spacer(),

            Text(
              value,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(title, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
