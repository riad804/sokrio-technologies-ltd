import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/user_repository.dart';
import '../entities/user.dart';

class GetUserDetail {
  final UserRepository repo;
  GetUserDetail(this.repo);
  Future<Either<Failure, User>> call(int id) => repo.getUserDetail(id);
}