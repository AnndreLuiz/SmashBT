import '../features/ranking/ranking_player_model.dart';

class RankingService {
  static RankingPlayerModel getPlayer(
    List<RankingPlayerModel> ranking,
    String playerName,
  ) {
    final existing = ranking.where((player) => player.player == playerName);

    if (existing.isNotEmpty) {
      return existing.first;
    }

    final player = RankingPlayerModel(player: playerName);

    ranking.add(player);

    return player;
  }

  static void addVictory(RankingPlayerModel player) {
    player.points += 30;

    player.victories++;
  }

  static void addChampion(RankingPlayerModel player) {
    player.points += 200;

    player.titles++;
  }

  static void addVice(RankingPlayerModel player) {
    player.points += 100;

    player.finals++;
  }

  static void addThird(RankingPlayerModel player) {
    player.points += 50;

    player.thirdPlaces++;
  }
}
