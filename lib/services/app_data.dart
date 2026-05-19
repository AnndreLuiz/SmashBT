import '../features/players/player_model.dart';
import '../features/ranking/ranking_player_model.dart';
import '../features/ranking/season_model.dart';
import '../features/tournaments/tournament_model.dart';

class AppData {
  static List<PlayerModel> players = [];

  static List<TournamentModel> tournaments = [];

  static List<RankingPlayerModel> rankingPlayers = [];

  static List<SeasonModel> seasons = [];
}
