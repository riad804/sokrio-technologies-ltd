import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    super.email,
    super.avatar,
    super.phone,
    super.pageFetched,
  });

  factory UserModel.fromJson(Map<String, dynamic> json, {required int page}) {
    final first = json['firstName'] ?? '';
    final last = json['lastName'] ?? '';
    final email = json['email'] as String?;
    final avatar = json['image'] as String?;
    final phone = json['phone'] as String? ?? _synthesizePhone(json['id']);
    return UserModel(
      id: json['id'] as int,
      firstName: first,
      lastName: last,
      email: email,
      avatar: avatar,
      phone: phone,
      pageFetched: page,
    );
  }

  static String _synthesizePhone(dynamic id) => '+1-555-${id ?? '0000'}';
}