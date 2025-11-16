import 'package:equatable/equatable.dart';
import 'user.dart';

class PaginatedUsers extends Equatable {
  final List<User> users;
  final bool hasMore;
  final int page;
  const PaginatedUsers({required this.users, required this.hasMore, required this.page});

  @override
  List<Object?> get props => [users, hasMore, page];
}