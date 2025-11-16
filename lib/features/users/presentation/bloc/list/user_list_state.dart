import 'package:equatable/equatable.dart';
import '../../../domain/entities/user.dart';

class UserListState extends Equatable {
  final List<User> users;
  final bool isLoading;
  final bool isRefreshing;
  final bool hasMore;
  final String? error;
  final String searchQuery;

  const UserListState({
    this.users = const [],
    this.isLoading = false,
    this.isRefreshing = false,
    this.hasMore = true,
    this.error,
    this.searchQuery = '',
  });

  UserListState copyWith({
    List<User>? users,
    bool? isLoading,
    bool? isRefreshing,
    bool? hasMore,
    String? error,
    String? searchQuery,
  }) {
    return UserListState(
      users: users ?? this.users,
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      hasMore: hasMore ?? this.hasMore,
      error: error,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [users, isLoading, isRefreshing, hasMore, error, searchQuery];
}