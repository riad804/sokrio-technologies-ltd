import 'package:equatable/equatable.dart';
import '../../../domain/entities/user.dart';

class UserDetailState extends Equatable {
  final User? user;
  final bool isLoading;
  final String? error;

  const UserDetailState({this.user, this.isLoading = false, this.error});

  UserDetailState copyWith({User? user, bool? isLoading, String? error}) {
    return UserDetailState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [user, isLoading, error];
}