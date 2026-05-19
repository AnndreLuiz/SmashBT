import 'package:smashbt/features/matches/match_model.dart';

class TournamentModel {
  final String name;
  final String type;
  final String category;

  final List<String> players;

  final List<MatchModel> matches;

  final bool finished;

  TournamentModel({
    required this.name,
    required this.type,
    required this.category,
    this.players = const [],
    this.matches = const [],
    this.finished = false,
  });

  TournamentModel copyWith({
    String? name,
    String? type,
    String? category,
    List<String>? players,
    List<MatchModel>? matches,
    bool? finished,
  }) {
    return TournamentModel(
      name: name ?? this.name,
      type: type ?? this.type,
      category: category ?? this.category,
      players: players ?? this.players,
      matches: matches ?? this.matches,
      finished: finished ?? this.finished,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'type': type,
      'category': category,
      'players': players,
      'finished': finished,
      'matches': matches.map((match) => match.toMap()).toList(),
    };
  }

  factory TournamentModel.fromMap(Map<String, dynamic> map) {
    return TournamentModel(
      name: map['name'],
      type: map['type'],
      category: map['category'],
      players: List<String>.from(map['players']),
      finished: map['finished'],
      matches: (map['matches'] as List)
          .map((item) => MatchModel.fromMap(item))
          .toList(),
    );
  }
}
