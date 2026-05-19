import 'package:flutter/material.dart';
import 'package:smashbt/features/matches/match_model.dart';
import '../../services/app_data.dart';
import '../../core/widgets/bracket_match_card.dart';
import 'tournament_model.dart';
import '../../services/storage_service.dart';

class TournamentsPage extends StatefulWidget {
  const TournamentsPage({super.key});

  @override
  State<TournamentsPage> createState() => _TournamentsPageState();
}

class _TournamentsPageState extends State<TournamentsPage> {
  @override
  void initState() {
    super.initState();

    loadTournaments();
  }

  Future<void> loadTournaments() async {
    final data = await StorageService.getList('tournaments');

    AppData.tournaments.clear();

    AppData.tournaments.addAll(
      data.map((item) => TournamentModel.fromMap(item)),
    );

    setState(() {});
  }

  Future<void> saveTournaments() async {
    await StorageService.saveList(
      'tournaments',
      AppData.tournaments.map((tournament) => tournament.toMap()).toList(),
    );
  }

  final tournaments = AppData.tournaments;

  final availablePlayers = AppData.players;

  final nameController = TextEditingController();

  final categoryController = TextEditingController();

  String selectedType = 'Simples';

  final List<String> tournamentTypes = [
    'Simples',
    'Grupo + Mata-mata',
    'Super 8',
    'Rei/Rainha',
  ];

  void createTournament() {
    if (nameController.text.isEmpty || categoryController.text.isEmpty) {
      return;
    }

    setState(() {
      tournaments.add(
        TournamentModel(
          name: nameController.text,
          type: selectedType,
          category: categoryController.text,
        ),
      );
    });

    nameController.clear();
    categoryController.clear();

    saveTournaments();
  }

  void deleteTournament(int index) {
    setState(() {
      tournaments.removeAt(index);
    });

    saveTournaments();
  }

  void addPlayerToTournament(int tournamentIndex, String playerName) {
    final tournament = tournaments[tournamentIndex];

    if (tournament.players.contains(playerName)) {
      return;
    }

    final updatedPlayers = [...tournament.players, playerName];

    setState(() {
      tournaments[tournamentIndex] = tournament.copyWith(
        players: updatedPlayers,
      );
    });
  }

  void generateMatches(int tournamentIndex) {
    final tournament = tournaments[tournamentIndex];

    if (tournament.players.length < 2) {
      return;
    }

    final List<MatchModel> generatedMatches = [];

    for (int i = 0; i < tournament.players.length; i += 2) {
      if (i + 1 < tournament.players.length) {
        generatedMatches.add(
          MatchModel(
            teamA: tournament.players[i],
            teamB: tournament.players[i + 1],
          ),
        );
      }
    }

    setState(() {
      tournaments[tournamentIndex] = tournament.copyWith(
        matches: generatedMatches,
      );
    });

    saveTournaments();
  }

  void updateScore(
    int tournamentIndex,
    int matchIndex,
    int scoreA,
    int scoreB,
  ) {
    final tournament = tournaments[tournamentIndex];

    final updatedMatches = [...tournament.matches];

    updatedMatches[matchIndex].scoreA = scoreA;
    updatedMatches[matchIndex].scoreB = scoreB;
    updatedMatches[matchIndex].finished = true;

    setState(() {
      tournaments[tournamentIndex] = tournament.copyWith(
        matches: updatedMatches,
      );
    });

    saveTournaments();
  }

  void generateNextPhase(int tournamentIndex) {
    final tournament = tournaments[tournamentIndex];

    final finishedMatches = tournament.matches
        .where((match) => match.finished)
        .toList();

    if (finishedMatches.length < 2) {
      return;
    }

    final winners = finishedMatches.map((match) => match.winner).toList();

    final List<MatchModel> nextMatches = [];

    for (int i = 0; i < winners.length; i += 2) {
      if (i + 1 < winners.length) {
        nextMatches.add(MatchModel(teamA: winners[i], teamB: winners[i + 1]));
      }
    }

    setState(() {
      tournaments[tournamentIndex] = tournament.copyWith(matches: nextMatches);
    });

    saveTournaments();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Torneios',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nome do torneio',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(
                    labelText: 'Categoria',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: DropdownButtonFormField<String>(
                  value: selectedType,
                  items: tournamentTypes.map((type) {
                    return DropdownMenuItem(value: type, child: Text(type));
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedType = value!;
                    });
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: createTournament,
                  child: const Text('Criar'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Expanded(
            child: ListView.builder(
              itemCount: tournaments.length,
              itemBuilder: (context, index) {
                final tournament = tournaments[index];

                return Card(
                  child: ExpansionTile(
                    leading: const Icon(Icons.emoji_events),

                    title: Text(tournament.name),

                    subtitle: Text(
                      '${tournament.type} • ${tournament.category}',
                    ),

                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Jogadores',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                generateMatches(index);
                              },
                              child: const Text('Gerar Confrontos'),
                            ),

                            const SizedBox(height: 24),

                            const Text(
                              'Confrontos',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 16),

                            Column(
                              children: tournament.matches.asMap().entries.map((
                                entry,
                              ) {
                                final matchIndex = entry.key;

                                final match = entry.value;

                                final scoreAController =
                                    TextEditingController();

                                final scoreBController =
                                    TextEditingController();

                                return Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      children: [
                                        Text(
                                          '${match.teamA} VS ${match.teamB}',
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 16),

                                        Row(
                                          children: [
                                            Expanded(
                                              child: TextField(
                                                controller: scoreAController,
                                                keyboardType:
                                                    TextInputType.number,
                                                decoration: InputDecoration(
                                                  labelText: match.teamA,
                                                  border:
                                                      const OutlineInputBorder(),
                                                ),
                                              ),
                                            ),

                                            const SizedBox(width: 16),

                                            Expanded(
                                              child: TextField(
                                                controller: scoreBController,
                                                keyboardType:
                                                    TextInputType.number,
                                                decoration: InputDecoration(
                                                  labelText: match.teamB,
                                                  border:
                                                      const OutlineInputBorder(),
                                                ),
                                              ),
                                            ),

                                            const SizedBox(width: 16),

                                            ElevatedButton(
                                              onPressed: () {
                                                updateScore(
                                                  index,
                                                  matchIndex,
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
                                              child: const Text('Salvar'),
                                            ),
                                          ],
                                        ),

                                        if (match.finished)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 16,
                                            ),
                                            child: Text(
                                              'Vencedor: ${match.winner}',
                                              style: const TextStyle(
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),

                            const SizedBox(height: 16),

                            ElevatedButton(
                              onPressed: () {
                                generateNextPhase(index);
                              },
                              child: const Text('Gerar Próxima Fase'),
                            ),

                            const SizedBox(height: 24),

                            const Text(
                              'Chaveamento',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 16),

                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    children: tournament.matches
                                        .map(
                                          (match) => BracketMatchCard(
                                            teamA: match.teamA,
                                            teamB: match.teamB,
                                            scoreA: match.scoreA,
                                            scoreB: match.scoreB,
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            Wrap(
                              spacing: 8,
                              children: tournament.players
                                  .map((player) => Chip(label: Text(player)))
                                  .toList(),
                            ),

                            const SizedBox(height: 16),

                            DropdownButton<String>(
                              hint: const Text('Adicionar jogador'),
                              items: availablePlayers
                                  .map(
                                    (player) => DropdownMenuItem(
                                      value: player.name,
                                      child: Text(
                                        '${player.name} (${player.category})',
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  addPlayerToTournament(index, value);
                                }
                              },
                            ),

                            const SizedBox(height: 16),

                            Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                onPressed: () {
                                  deleteTournament(index);
                                },
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
