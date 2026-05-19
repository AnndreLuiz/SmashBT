class RankingPlayerModel {
  final String player;

  int points;

  int titles;

  int finals;

  int thirdPlaces;

  int victories;

  RankingPlayerModel({
    required this.player,
    this.points = 0,
    this.titles = 0,
    this.finals = 0,
    this.thirdPlaces = 0,
    this.victories = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'player': player,
      'points': points,
      'titles': titles,
      'finals': finals,
      'thirdPlaces': thirdPlaces,
      'victories': victories,
    };
  }

  factory RankingPlayerModel.fromMap(Map<String, dynamic> map) {
    return RankingPlayerModel(
      player: map['player'],
      points: map['points'],
      titles: map['titles'],
      finals: map['finals'],
      thirdPlaces: map['thirdPlaces'],
      victories: map['victories'],
    );
  }
}
