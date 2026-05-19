import 'package:flutter/material.dart';
import 'package:smashbt/services/app_data.dart';
import 'player_model.dart';
import '../../services/storage_service.dart';

class PlayersPage extends StatefulWidget {
  const PlayersPage({super.key});

  @override
  State<PlayersPage> createState() => _PlayersPageState();
}

class _PlayersPageState extends State<PlayersPage> {
  final players = AppData.players;
  final nameController = TextEditingController();
  final categoryController = TextEditingController();
  final searchController = TextEditingController();

  int? editingIndex;

  @override
  void initState() {
    super.initState();

    loadPlayers();
  }

  Future<void> savePlayers() async {
    await StorageService.saveList(
      'players',
      players.map((player) => player.toMap()).toList(),
    );
  }

  Future<void> loadPlayers() async {
    final data = await StorageService.getList('players');

    players.clear();

    players.addAll(data.map((item) => PlayerModel.fromMap(item)));

    setState(() {});
  }

  void addOrEditPlayer() {
    if (nameController.text.isEmpty || categoryController.text.isEmpty) {
      return;
    }

    if (editingIndex != null) {
      setState(() {
        players[editingIndex!] = PlayerModel(
          name: nameController.text,
          category: categoryController.text,
          rankingPoints: players[editingIndex!].rankingPoints,
        );
      });

      editingIndex = null;
    } else {
      setState(() {
        players.add(
          PlayerModel(
            name: nameController.text,
            category: categoryController.text,
          ),
        );
      });
    }
    savePlayers();

    nameController.clear();
    categoryController.clear();
  }

  void editPlayer(int index) {
    final player = filteredPlayers[index];

    final realIndex = players.indexOf(player);

    nameController.text = player.name;
    categoryController.text = player.category;

    editingIndex = realIndex;
  }

  void deletePlayer(int index) {
    final player = filteredPlayers[index];

    setState(() {
      players.remove(player);
    });
    savePlayers();
  }

  List<PlayerModel> get filteredPlayers {
    if (searchController.text.isEmpty) {
      return players;
    }

    return players.where((player) {
      return player.name.toLowerCase().contains(
        searchController.text.toLowerCase(),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Jogadores',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  decoration: const InputDecoration(
                    hintText: 'Pesquisar jogador...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) {
                    setState(() {});
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nome',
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

              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: addOrEditPlayer,
                  child: Text(editingIndex != null ? 'Salvar' : 'Adicionar'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Expanded(
            child: ListView.builder(
              itemCount: filteredPlayers.length,
              itemBuilder: (context, index) {
                final player = filteredPlayers[index];

                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.person),

                    title: Text(player.name),

                    subtitle: Text(player.category),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${player.rankingPoints} pts'),

                        const SizedBox(width: 16),

                        IconButton(
                          onPressed: () {
                            editPlayer(index);
                          },
                          icon: const Icon(Icons.edit),
                        ),

                        IconButton(
                          onPressed: () {
                            deletePlayer(index);
                          },
                          icon: const Icon(Icons.delete, color: Colors.red),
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
    );
  }
}
