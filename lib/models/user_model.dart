/// 用户模型
class UserModel {
  final String id;
  final String name;
  final int age;
  final String imageUrl;
  final String? bio;
  final bool isOnline;
  final bool isVerified;
  final String? location;

  UserModel({
    required this.id,
    required this.name,
    required this.age,
    required this.imageUrl,
    this.bio,
    this.isOnline = false,
    this.isVerified = false,
    this.location,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      age: json['age'] ?? 0,
      imageUrl: json['imageUrl'] ?? '',
      bio: json['bio'],
      isOnline: json['isOnline'] ?? false,
      isVerified: json['isVerified'] ?? false,
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'imageUrl': imageUrl,
      'bio': bio,
      'isOnline': isOnline,
      'isVerified': isVerified,
      'location': location,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    int? age,
    String? imageUrl,
    String? bio,
    bool? isOnline,
    bool? isVerified,
    String? location,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      imageUrl: imageUrl ?? this.imageUrl,
      bio: bio ?? this.bio,
      isOnline: isOnline ?? this.isOnline,
      isVerified: isVerified ?? this.isVerified,
      location: location ?? this.location,
    );
  }
}
