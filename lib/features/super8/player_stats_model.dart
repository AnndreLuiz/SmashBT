class PlayerStatsModel {
  final String player;

  int wins;
  int losses;

  int gamesWon;
  int gamesLost;

  int saldo;

  PlayerStatsModel({
    required this.player,
    this.wins = 0,
    this.losses = 0,
    this.gamesWon = 0,
    this.gamesLost = 0,
    this.saldo = 0,
  });
}
