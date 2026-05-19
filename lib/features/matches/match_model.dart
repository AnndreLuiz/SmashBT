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

  Map<String, dynamic> toMap() {
    return {
      'teamA': teamA,
      'teamB': teamB,
      'scoreA': scoreA,
      'scoreB': scoreB,
      'finished': finished,
    };
  }

  factory MatchModel.fromMap(Map<String, dynamic> map) {
    return MatchModel(
      teamA: map['teamA'],
      teamB: map['teamB'],
      scoreA: map['scoreA'],
      scoreB: map['scoreB'],
      finished: map['finished'],
    );
  }
}
