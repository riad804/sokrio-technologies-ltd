import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/user_repository.dart';

class RefreshUsers {
  final UserRepository repo;
  RefreshUsers(this.repo);
  Future<Either<Failure, void>> call() => repo.refreshAll();
}