import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String firstName;
  final String lastName;
  final String? email;
  final String? avatar;
  final String? phone;
  final int? pageFetched;

  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.email,
    this.avatar,
    this.phone,
    this.pageFetched,
  });

  String get fullName => '$firstName $lastName';

  @override
  List<Object?> get props => [id, firstName, lastName, email, avatar, phone, pageFetched];
}