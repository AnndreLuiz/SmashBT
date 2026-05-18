import 'package:flutter/material.dart';
import 'package:smashbt/features/super8/super8_marth_model.dart';

class Super8Page extends StatefulWidget {
  const Super8Page({super.key});

  @override
  State<Super8Page> createState() => _Super8PageState();
}

class _Super8PageState extends State<Super8Page> {
  final List<String> players = [];

  final playerController = TextEditingController();

  final List<Super8MatchModel> groupA = [];

  final List<Super8MatchModel> groupB = [];

  void addPlayer() {
    if (playerController.text.isEmpty) {
      return;
    }

    if (players.length >= 8) {
      return;
    }

    setState(() {
      players.add(playerController.text);
    });

    playerController.clear();
  }

  void generateGroups() {
    if (players.length != 8) {
      return;
    }

    final a = players.sublist(0, 4);
    final b = players.sublist(4, 8);

    groupA.clear();
    groupB.clear();

    generateMatches(a, groupA);
    generateMatches(b, groupB);

    setState(() {});
  }

  void generateMatches(
    List<String> groupPlayers,
    List<Super8MatchModel> matches,
  ) {
    for (int i = 0; i < groupPlayers.length; i++) {
      for (int j = i + 1; j < groupPlayers.length; j++) {
        matches.add(
          Super8MatchModel(playerA: groupPlayers[i], playerB: groupPlayers[j]),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Super 8',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: playerController,
                  decoration: const InputDecoration(
                    labelText: 'Jogador',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              ElevatedButton(
                onPressed: addPlayer,
                child: const Text('Adicionar'),
              ),

              const SizedBox(width: 16),

              ElevatedButton(
                onPressed: generateGroups,
                child: const Text('Gerar Super 8'),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Wrap(
            spacing: 8,
            children: players
                .map((player) => Chip(label: Text(player)))
                .toList(),
          ),

          const SizedBox(height: 32),

          Expanded(
            child: Row(
              children: [
                Expanded(child: buildGroup('Grupo A', groupA)),

                const SizedBox(width: 24),

                Expanded(child: buildGroup('Grupo B', groupB)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildGroup(String title, List<Super8MatchModel> matches) {
    return Container(
      padding: const EdgeInsets.all(16),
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

          const SizedBox(height: 16),

          Expanded(
            child: ListView(
              children: matches
                  .map(
                    (match) => Card(
                      child: ListTile(
                        title: Text('${match.playerA} VS ${match.playerB}'),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
