import 'package:equatable/equatable.dart';

abstract class UserListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadInitial extends UserListEvent {}
class LoadMore extends UserListEvent {}
class PullToRefresh extends UserListEvent {}
class SearchQueryChanged extends UserListEvent {
  final String query;
  SearchQueryChanged(this.query);
  @override
  List<Object?> get props => [query];
}
class RetryRequested extends UserListEvent {}