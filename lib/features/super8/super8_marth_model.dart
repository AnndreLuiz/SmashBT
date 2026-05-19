class Super8MatchModel {
  final String player1;

  final String player2;

  final String player3;

  final String player4;

  int teamAScore;

  int teamBScore;

  bool finished;

  Super8MatchModel({
    required this.player1,
    required this.player2,
    required this.player3,
    required this.player4,
    this.teamAScore = 0,
    this.teamBScore = 0,
    this.finished = false,
  });
}
