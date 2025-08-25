class PlayerModel implements Comparable<PlayerModel> {
  late int bestScore;
  late String name;
  late int totalAnswered;
  late int totalMistakes;
  late String imagePath;

  PlayerModel({
    required this.bestScore,
    required this.name,
    required this.totalAnswered,
    required this.totalMistakes,
    required this.imagePath,
  });

  PlayerModel.fromJson(Map<String, dynamic> json) {
    bestScore = json['bestScore'];
    name = json['name'];
    imagePath = json['imagePath'];
    totalMistakes = json['totalMistakes'];
    totalAnswered = json['totalAnswered'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['imagePath'] = imagePath;
    data['name'] = name;
    data['totalAnswered'] = totalAnswered;
    data['totalMistakes'] = totalMistakes;
    data['bestScore'] = bestScore;
    return data;
  }

  @override
  int compareTo(PlayerModel other) {
    return ((other.totalAnswered - other.totalMistakes) -
        (totalAnswered - totalMistakes));
  }
}
