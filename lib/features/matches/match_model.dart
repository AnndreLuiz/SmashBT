class MatchModel {
  final String teamA;
  final String teamB;

  int scoreA;
  int scoreB;

  bool finished;

  MatchModel({
    required this.teamA,
    required this.teamB,
    this.scoreA = 0,
    this.scoreB = 0,
    this.finished = false,
  });

  String get winner {
    if (scoreA > scoreB) {
      return teamA;
    }

    return teamB;
  }
}
