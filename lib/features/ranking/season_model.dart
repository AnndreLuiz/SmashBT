class SeasonModel {
  final String name;

  final List<String> stages;

  SeasonModel({required this.name, this.stages = const []});

  Map<String, dynamic> toMap() {
    return {'name': name, 'stages': stages};
  }

  factory SeasonModel.fromMap(Map<String, dynamic> map) {
    return SeasonModel(
      name: map['name'],
      stages: List<String>.from(map['stages']),
    );
  }
}
