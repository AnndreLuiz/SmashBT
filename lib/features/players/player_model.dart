class PlayerModel {
  final String name;
  final String category;
  final int rankingPoints;

  PlayerModel({
    required this.name,
    required this.category,
    this.rankingPoints = 0,
  });

  Map<String, dynamic> toMap() {
    return {'name': name, 'category': category, 'rankingPoints': rankingPoints};
  }

  factory PlayerModel.fromMap(Map<String, dynamic> map) {
    return PlayerModel(
      name: map['name'],
      category: map['category'],
      rankingPoints: map['rankingPoints'] ?? 0,
    );
  }
}
