import 'package:flutter/material.dart';
import 'package:smashbt/features/super8/player_stats_model.dart';
import 'package:smashbt/features/super8/super8_marth_model.dart';

import '../../services/app_data.dart';
import '../../services/ranking_service.dart';

class Super8Page extends StatefulWidget {
  const Super8Page({super.key});

  @override
  State<Super8Page> createState() => _Super8PageState();
}

class _Super8PageState extends State<Super8Page> {
  final List<String> players = [];

  final List<Super8MatchModel> matches = [];

  final playerController = TextEditingController();

  final List<PlayerStatsModel> ranking = [];

  bool stageFinished = false;

  void addPlayer() {
    if (playerController.text.isEmpty) {
      return;
    }

    if (players.length >= 8) {
      return;
    }

    setState(() {
      players.add(playerController.text);

      ranking.add(PlayerStatsModel(player: playerController.text));
    });

    playerController.clear();
  }

  void finishSuper8Stage() {
    if (stageFinished) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Essa etapa já foi finalizada.')),
      );

      return;
    }

    final unfinishedMatches = matches.where((match) => !match.finished);

    if (unfinishedMatches.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Finalize todas as partidas.')),
      );

      return;
    }

    final orderedRanking = [...ranking];

    orderedRanking.sort((a, b) {
      if (b.wins != a.wins) {
        return b.wins.compareTo(a.wins);
      }

      if (b.saldo != a.saldo) {
        return b.saldo.compareTo(a.saldo);
      }

      return b.gamesWon.compareTo(a.gamesWon);
    });

    for (final playerStats in orderedRanking) {
      final rankingPlayer = RankingService.getPlayer(
        AppData.rankingPlayers,
        playerStats.player,
      );

      for (int i = 0; i < playerStats.wins; i++) {
        RankingService.addVictory(rankingPlayer);
      }
    }

    RankingService.addChampion(
      RankingService.getPlayer(
        AppData.rankingPlayers,
        orderedRanking[0].player,
      ),
    );

    RankingService.addVice(
      RankingService.getPlayer(
        AppData.rankingPlayers,
        orderedRanking[1].player,
      ),
    );

    RankingService.addThird(
      RankingService.getPlayer(
        AppData.rankingPlayers,
        orderedRanking[2].player,
      ),
    );

    stageFinished = true;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Etapa finalizada com sucesso!')),
    );

    setState(() {});
  }

  void generateMatches() {
    if (players.length != 8) {
      return;
    }

    matches.clear();

    final usedPartners = <String>{};

    void addMatch(String a, String b, String c, String d) {
      final pair1 = [a, b]..sort();

      final pair2 = [c, d]..sort();

      final key1 = pair1.join('-');

      final key2 = pair2.join('-');

      if (usedPartners.contains(key1) || usedPartners.contains(key2)) {
        return;
      }

      usedPartners.add(key1);

      usedPartners.add(key2);

      matches.add(
        Super8MatchModel(player1: a, player2: b, player3: c, player4: d),
      );
    }

    addMatch(players[0], players[1], players[2], players[3]);

    addMatch(players[4], players[5], players[6], players[7]);

    addMatch(players[0], players[2], players[1], players[3]);

    addMatch(players[4], players[6], players[5], players[7]);

    addMatch(players[0], players[3], players[1], players[2]);

    addMatch(players[4], players[7], players[5], players[6]);

    addMatch(players[0], players[4], players[1], players[5]);

    addMatch(players[2], players[6], players[3], players[7]);

    setState(() {});
  }

  void saveResult(Super8MatchModel match, int scoreA, int scoreB) {
    if (match.finished) {
      return;
    }

    match.teamAScore = scoreA;

    match.teamBScore = scoreB;

    match.finished = true;

    final teamAPlayers = [match.player1, match.player2];

    final teamBPlayers = [match.player3, match.player4];

    final saldoA = scoreA - scoreB;

    final saldoB = scoreB - scoreA;

    for (final player in ranking) {
      if (teamAPlayers.contains(player.player)) {
        player.gamesWon += scoreA;

        player.gamesLost += scoreB;

        player.saldo += saldoA;

        if (scoreA > scoreB) {
          player.wins++;
        } else {
          player.losses++;
        }
      }

      if (teamBPlayers.contains(player.player)) {
        player.gamesWon += scoreB;

        player.gamesLost += scoreA;

        player.saldo += saldoB;

        if (scoreB > scoreA) {
          player.wins++;
        } else {
          player.losses++;
        }
      }
    }

    ranking.sort((a, b) {
      if (b.wins != a.wins) {
        return b.wins.compareTo(a.wins);
      }

      if (b.saldo != a.saldo) {
        return b.saldo.compareTo(a.saldo);
      }

      return b.gamesWon.compareTo(a.gamesWon);
    });

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            flex: 2,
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
                      onPressed: generateMatches,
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

                const SizedBox(height: 24),

                Expanded(
                  child: ListView.builder(
                    itemCount: ranking.length,
                    itemBuilder: (context, index) {
                      final player = ranking[index];

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFD54F),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '${index + 1}',
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 16),

                                  Expanded(
                                    child: Text(
                                      player.player,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  Text(
                                    'Saldo ${player.saldo}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 16),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  statItem('Vitórias', player.wins.toString()),

                                  statItem(
                                    'Derrotas',
                                    player.losses.toString(),
                                  ),

                                  statItem(
                                    'Games +',
                                    player.gamesWon.toString(),
                                  ),

                                  statItem(
                                    'Games -',
                                    player.gamesLost.toString(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 24),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Partidas',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: ListView.builder(
                      itemCount: matches.length,
                      itemBuilder: (context, index) {
                        final match = matches[index];

                        final scoreAController = TextEditingController();

                        final scoreBController = TextEditingController();

                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Text(
                                  '${match.player1} / ${match.player2}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                const Text('VS'),

                                const SizedBox(height: 8),

                                Text(
                                  '${match.player3} / ${match.player4}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),

                                const SizedBox(height: 16),

                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: scoreAController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          labelText: 'Dupla A',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(width: 16),

                                    Expanded(
                                      child: TextField(
                                        controller: scoreBController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          labelText: 'Dupla B',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(width: 16),

                                    ElevatedButton(
                                      onPressed: match.finished
                                          ? null
                                          : () {
                                              saveResult(
                                                match,
                                                int.tryParse(
                                                      scoreAController.text,
                                                    ) ??
                                                    0,
                                                int.tryParse(
                                                      scoreBController.text,
                                                    ) ??
                                                    0,
                                              );
                                            },
                                      child: Text(
                                        match.finished
                                            ? 'Finalizado'
                                            : 'Salvar',
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: stageFinished ? null : finishSuper8Stage,
                      icon: const Icon(Icons.emoji_events),
                      label: Text(
                        stageFinished ? 'Etapa Finalizada' : 'Finalizar Etapa',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget statItem(String title, String value) {
  return Column(
    children: [
      Text(
        value,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),

      const SizedBox(height: 4),

      Text(title, style: const TextStyle(color: Colors.white70)),
    ],
  );
}
