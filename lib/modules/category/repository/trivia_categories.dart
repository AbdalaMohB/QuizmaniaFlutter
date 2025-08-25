class TriviaCategories {
  List<TriviaCategory>? triviaCategories;

  TriviaCategories({this.triviaCategories});

  TriviaCategories.fromJson(Map<String, dynamic> json) {
    if (json['trivia_categories'] != null) {
      triviaCategories = <TriviaCategory>[];
      json['trivia_categories'].forEach((v) {
        triviaCategories!.add(new TriviaCategory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.triviaCategories != null) {
      data['trivia_categories'] = this.triviaCategories!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class TriviaCategory {
  int? id;
  String? name;

  TriviaCategory({this.id, this.name});

  TriviaCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
