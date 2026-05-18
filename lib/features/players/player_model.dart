class PlayerModel {
  final String name;
  final String category;
  final int rankingPoints;

  PlayerModel({
    required this.name,
    required this.category,
    this.rankingPoints = 0,
  });
}
