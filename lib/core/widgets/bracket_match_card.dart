import 'package:flutter/material.dart';

class BracketMatchCard extends StatelessWidget {
  final String teamA;
  final String teamB;

  final int scoreA;
  final int scoreB;

  const BracketMatchCard({
    super.key,
    required this.teamA,
    required this.teamB,
    required this.scoreA,
    required this.scoreB,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [row(teamA, scoreA), const Divider(), row(teamB, scoreB)],
      ),
    );
  }

  Widget row(String team, int score) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            team,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        Text(score.toString(), style: const TextStyle(fontSize: 18)),
      ],
    );
  }
}
