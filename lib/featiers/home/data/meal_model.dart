class MealModel {
  int? id;
  final String title;
  final String image;
  final String description;
  final double rate;
  final String time;

  MealModel({
    this.id,
    required this.title,
    required this.image,
    required this.description,
    required this.rate,
    required this.time,
  });

  factory MealModel.fromMap(Map<String, dynamic> data) {
    return MealModel(
      id: data['id'],
      title: data['title'],
      image: data['image'],
      description: data['description'],
      rate: data['rate'],
      time: data['time'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'image': image,
      'description': description,
      'rate': rate,
      'time': time,
    };
  }
}
