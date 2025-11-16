import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/user_repository.dart';
import '../entities/user.dart';

class SearchLocalUsers {
  final UserRepository repo;
  SearchLocalUsers(this.repo);
  Future<Either<Failure, List<User>>> call(String query) => repo.searchLocalUsers(query);
}