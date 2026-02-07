import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String email;
  final String username;
  final String imageUrl;

  const UserProfile({
    required this.id,
    required this.email,
    required this.username,
    required this.imageUrl,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      email: json['email'],
      username: json['username'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'username': username,
    'imageUrl': imageUrl,
  };

  @override
  List<Object?> get props => [id, email, username, imageUrl];
}
