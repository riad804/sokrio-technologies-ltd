import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_users.dart';
import '../../../domain/usecases/search_local_users.dart';
import 'user_list_event.dart';
import 'user_list_state.dart';

class UserListBloc extends Bloc<UserListEvent, UserListState> {
  final GetUsers getUsers;
  final SearchLocalUsers searchLocalUsers;

  int _page = 1;
  final int _perPage = 10;
  bool _isFetching = false;

  UserListBloc({required this.getUsers, required this.searchLocalUsers})
      : super(const UserListState()) {
    on<LoadInitial>(_onLoadInitial);
    on<LoadMore>(_onLoadMore);
    on<PullToRefresh>(_onRefresh);
    on<SearchQueryChanged>(_onSearch);
    on<RetryRequested>(_onRetry);
  }

  Future<void> _onLoadInitial(LoadInitial event, Emitter<UserListState> emit) async {
    if (_isFetching) return;
    _isFetching = true;
    emit(state.copyWith(isLoading: true, error: null));
    final result = await getUsers(page: _page, perPage: _perPage);
    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, error: failure.message)),
          (pageData) {
        _page = pageData.page + 1;
        emit(state.copyWith(
          users: pageData.users,
          hasMore: pageData.hasMore,
          isLoading: false,
          error: null,
        ));
      },
    );
    _isFetching = false;
  }

  Future<void> _onLoadMore(LoadMore event, Emitter<UserListState> emit) async {
    if (_isFetching || !state.hasMore) return;
    _isFetching = true;
    final result = await getUsers(page: _page, perPage: _perPage);
    result.fold(
          (failure) => emit(state.copyWith(error: failure.message)),
          (pageData) {
        _page = pageData.page + 1;
        emit(state.copyWith(
          users: [...state.users, ...pageData.users],
          hasMore: pageData.hasMore,
          error: null,
        ));
      },
    );
    _isFetching = false;
  }

  Future<void> _onRefresh(PullToRefresh event, Emitter<UserListState> emit) async {
    if (_isFetching) return;
    _isFetching = true;
    emit(state.copyWith(isRefreshing: true, error: null));
    _page = 1;
    final result = await getUsers(page: _page, perPage: _perPage);
    result.fold(
          (failure) => emit(state.copyWith(isRefreshing: false, error: failure.message)),
          (pageData) {
        _page = pageData.page + 1;
        emit(state.copyWith(
          users: pageData.users,
          hasMore: pageData.hasMore,
          isRefreshing: false,
          error: null,
        ));
      },
    );
    _isFetching = false;
  }

  Future<void> _onSearch(SearchQueryChanged event, Emitter<UserListState> emit) async {
    final query = event.query;
    emit(state.copyWith(searchQuery: query));
    if (query.trim().isEmpty) return; // Keep current list

    final res = await searchLocalUsers(query);
    res.fold(
          (failure) => emit(state.copyWith(error: failure.message)),
          (filtered) => emit(state.copyWith(users: filtered, error: null)),
    );
  }

  Future<void> _onRetry(RetryRequested event, Emitter<UserListState> emit) async {
    _page = 1;
    add(LoadInitial());
  }
}