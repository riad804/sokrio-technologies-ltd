import 'package:equatable/equatable.dart';

abstract class UserDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class LoadUserDetail extends UserDetailEvent {
  final int id;
  LoadUserDetail(this.id);
  @override
  List<Object?> get props => [id];
}