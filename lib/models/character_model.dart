class Character {
  final String fullName;
  final String nickname;
  final String hogwartsHouse;
  final String image;

  Character({
    required this.fullName,
    required this.nickname,
    required this.hogwartsHouse,
    required this.image,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      fullName: json['fullName'] ?? '',
      nickname: json['nickname'] ?? '',
      hogwartsHouse: json['hogwartsHouse'] ?? 'Unknown',
      image: json['image'] ?? '',
    );
  }
}
