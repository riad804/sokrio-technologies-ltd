import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_user_detail.dart';
import 'user_detail_event.dart';
import 'user_detail_state.dart';

class UserDetailBloc extends Bloc<UserDetailEvent, UserDetailState> {
  final GetUserDetail getDetail;
  UserDetailBloc({required this.getDetail}) : super(const UserDetailState()) {
    on<LoadUserDetail>(_onLoad);
  }

  Future<void> _onLoad(LoadUserDetail event, Emitter<UserDetailState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    final res = await getDetail(event.id);
    res.fold(
          (failure) => emit(state.copyWith(isLoading: false, error: failure.message)),
          (user) => emit(state.copyWith(isLoading: false, user: user, error: null)),
    );
  }
}