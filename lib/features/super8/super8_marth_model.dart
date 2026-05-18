class Super8MatchModel {
  final String playerA;
  final String playerB;

  int scoreA;
  int scoreB;

  bool finished;

  Super8MatchModel({
    required this.playerA,
    required this.playerB,
    this.scoreA = 0,
    this.scoreB = 0,
    this.finished = false,
  });

  String get winner {
    if (scoreA > scoreB) {
      return playerA;
    }

    return playerB;
  }
}
